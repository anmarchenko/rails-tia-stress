# frozen_string_literal: true

module WorkloadPaths
  class Path1816
    INDEX = 1816
    MODEL_OFFSETS = [90, 149, 178, 28, 143, 15, 194, 146, 79, 121, 100, 160].freeze
    SALT = 59592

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
