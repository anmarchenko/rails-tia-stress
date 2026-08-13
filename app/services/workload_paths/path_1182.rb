# frozen_string_literal: true

module WorkloadPaths
  class Path1182
    INDEX = 1182
    MODEL_OFFSETS = [36, 67, 129, 147, 86, 28, 34, 181, 95, 18, 5, 107].freeze
    SALT = 30823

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
