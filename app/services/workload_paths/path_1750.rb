# frozen_string_literal: true

module WorkloadPaths
  class Path1750
    INDEX = 1750
    MODEL_OFFSETS = [68, 105, 179, 129, 197, 143, 180, 149, 147, 14, 117].freeze
    SALT = 61987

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
