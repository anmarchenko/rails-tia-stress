# frozen_string_literal: true

module WorkloadPaths
  class Path2025
    INDEX = 2025
    MODEL_OFFSETS = [56, 24, 198, 38, 115, 142, 134, 17, 55, 137, 63, 85].freeze
    SALT = 61891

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
