# frozen_string_literal: true

module WorkloadPaths
  class Path6493
    INDEX = 6493
    MODEL_OFFSETS = [191, 168, 92, 171, 43, 158, 114, 7, 56, 39, 138, 50].freeze
    SALT = 95147

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
