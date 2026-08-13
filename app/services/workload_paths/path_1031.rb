# frozen_string_literal: true

module WorkloadPaths
  class Path1031
    INDEX = 1031
    MODEL_OFFSETS = [172, 36, 197, 113, 30, 45, 149, 189, 125, 194, 134].freeze
    SALT = 33086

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
