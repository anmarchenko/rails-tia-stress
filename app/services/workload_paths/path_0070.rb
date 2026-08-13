# frozen_string_literal: true

module WorkloadPaths
  class Path0070
    INDEX = 70
    MODEL_OFFSETS = [165, 21, 69, 53, 175, 58, 131, 18, 42].freeze
    SALT = 72892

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
