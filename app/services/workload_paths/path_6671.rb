# frozen_string_literal: true

module WorkloadPaths
  class Path6671
    INDEX = 6671
    MODEL_OFFSETS = [70, 87, 151, 34, 13, 129, 105, 72, 147, 88, 26, 130].freeze
    SALT = 55082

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
