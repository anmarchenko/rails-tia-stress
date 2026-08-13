# frozen_string_literal: true

module WorkloadPaths
  class Path2223
    INDEX = 2223
    MODEL_OFFSETS = [62, 22, 193, 35, 81, 25, 74].freeze
    SALT = 67578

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
