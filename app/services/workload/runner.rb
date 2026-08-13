# frozen_string_literal: true

module Workload
  class Runner
    Summary = Data.define(
      :checksum,
      :model_instances,
      :model_variant_instances,
      :persisted_records,
      :path_results
    )

    class << self
      def call(seed:, factory: FactoryBot)
        project = factory.create(:project, name: "Project #{seed}")
        allocations = positive_integer_env("WORKLOAD_MODEL_ALLOCATIONS", 3)
        persisted_limit = positive_integer_env("WORKLOAD_PERSISTED_RECORDS", 12)
        model_indexes = sample_with_anchor(Catalog::MODEL_INDEXES, MODELS_PER_TEST, seed ^ 0x4D0D3E1)
        records = build_records(factory, project, seed, allocations, persisted_limit, model_indexes)
        model_variant_instances = allocate_model_variants(model_indexes, seed)
        results = execute_paths(records, seed, allocations)

        Summary.new(
          checksum: checksum(results),
          model_instances: records.length,
          model_variant_instances: model_variant_instances,
          persisted_records: [persisted_limit, records.length].min,
          path_results: results.length
        )
      end

      private

      def build_records(factory, project, seed, allocations, persisted_limit, model_indexes)
        records = model_indexes.flat_map do |model_index|
          factory_name = Catalog::MODEL_FACTORY_NAMES.fetch(model_index)
          Array.new(allocations) do |allocation_index|
            sequence = (seed * MODEL_COUNT * allocations) + (model_index * allocations) + allocation_index
            factory.build(
              factory_name,
              project: project,
              name: "record-#{sequence}",
              category: "bucket-#{model_index % 17}",
              sequence: sequence,
              metadata: {seed: seed, model: model_index, allocation: allocation_index}
            )
          end
        end

        records.first(persisted_limit).each(&:save!)
        records
      end

      def execute_paths(records, seed, allocations)
        records_by_model = records.each_slice(allocations).to_a
        path_indexes = sample_with_anchor(Catalog::PATH_INDEXES, PATHS_PER_TEST, seed ^ 0x7A7A5EED)
        path_classes = path_indexes.map { |index| Catalog::PATH_CLASS_NAMES.fetch(index).constantize }
        midpoint = path_classes.length / 2
        foreground_paths = path_classes.first(midpoint)
        background_paths = path_classes.drop(midpoint)

        unless threaded?
          return execute_path_slice(foreground_paths, records_by_model, seed) +
            execute_path_slice(background_paths, records_by_model, seed)
        end

        background_results = nil
        request_thread = Thread.new do
          Thread.current.name = "puma-workload-simulator" if Thread.current.respond_to?(:name=)
          background_results = execute_path_slice(background_paths, records_by_model, seed)
        end
        foreground_results = execute_path_slice(foreground_paths, records_by_model, seed)
        request_thread.join
        foreground_results + background_results
      end

      def allocate_model_variants(model_indexes, seed)
        variants_per_model = nonnegative_integer_env("WORKLOAD_MODEL_VARIANTS", 0)
        if variants_per_model > MODEL_VARIANTS_PER_CLASS
          raise ArgumentError, "WORKLOAD_MODEL_VARIANTS must not exceed #{MODEL_VARIANTS_PER_CLASS}"
        end
        return 0 if variants_per_model.zero?

        model_indexes.flat_map do |model_index|
          model_class = Catalog::MODEL_CLASS_NAMES.fetch(model_index).constantize
          model_class::ALLOCATION_VARIANTS.first(variants_per_model).map do |variant_class|
            variant_class.new(seed)
          end
        end.length
      end

      def execute_path_slice(path_classes, records_by_model, seed)
        path_classes.map { |path_class| path_class.call(records_by_model, seed) }
      end

      def checksum(results)
        results.sum
      end

      def threaded?
        ENV.fetch("WORKLOAD_THREADED", "true") != "false"
      end

      def positive_integer_env(name, default)
        value = Integer(ENV.fetch(name, default.to_s), 10)
        raise ArgumentError, "#{name} must be positive" unless value.positive?

        value
      end

      def nonnegative_integer_env(name, default)
        value = Integer(ENV.fetch(name, default.to_s), 10)
        raise ArgumentError, "#{name} must not be negative" if value.negative?

        value
      end

      def sample_with_anchor(population, count, seed)
        [population.first] + population.drop(1).sample(count - 1, random: Random.new(seed))
      end
    end
  end
end
