# frozen_string_literal: true

module WorkloadPaths
  class Path2263
    INDEX = 2263
    MODEL_OFFSETS = [193, 113, 15, 61, 147, 73, 188, 62, 35, 151].freeze
    SALT = 96427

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
