# frozen_string_literal: true

module WorkloadPaths
  class Path0338
    INDEX = 338
    MODEL_OFFSETS = [28, 170, 58, 4, 137, 74, 105, 6, 188, 157].freeze
    SALT = 89542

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
