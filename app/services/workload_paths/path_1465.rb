# frozen_string_literal: true

module WorkloadPaths
  class Path1465
    INDEX = 1465
    MODEL_OFFSETS = [179, 64, 14, 109, 15, 164, 156, 61, 175, 59, 148].freeze
    SALT = 60942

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
