# frozen_string_literal: true

module WorkloadPaths
  class Path2812
    INDEX = 2812
    MODEL_OFFSETS = [145, 106, 11, 74, 43, 182, 189, 98, 45, 146, 15].freeze
    SALT = 63935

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
