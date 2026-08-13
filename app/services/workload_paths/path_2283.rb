# frozen_string_literal: true

module WorkloadPaths
  class Path2283
    INDEX = 2283
    MODEL_OFFSETS = [82, 1, 37, 180, 61, 133, 129, 44, 24, 86, 118, 57].freeze
    SALT = 75738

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
