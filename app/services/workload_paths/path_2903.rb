# frozen_string_literal: true

module WorkloadPaths
  class Path2903
    INDEX = 2903
    MODEL_OFFSETS = [194, 196, 182, 184, 11, 63, 146, 175, 102, 145, 66, 147].freeze
    SALT = 68025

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
