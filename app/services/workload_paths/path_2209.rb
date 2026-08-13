# frozen_string_literal: true

module WorkloadPaths
  class Path2209
    INDEX = 2209
    MODEL_OFFSETS = [62, 127, 85, 120, 59, 72, 179, 94, 124, 8, 67, 147].freeze
    SALT = 84839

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
