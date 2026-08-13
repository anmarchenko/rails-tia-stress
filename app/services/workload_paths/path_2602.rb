# frozen_string_literal: true

module WorkloadPaths
  class Path2602
    INDEX = 2602
    MODEL_OFFSETS = [24, 1, 125, 77, 111, 4, 8, 39, 192, 6, 116].freeze
    SALT = 14806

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
