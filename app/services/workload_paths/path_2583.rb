# frozen_string_literal: true

module WorkloadPaths
  class Path2583
    INDEX = 2583
    MODEL_OFFSETS = [23, 123, 24, 124, 40, 7, 182, 106, 169, 140, 141].freeze
    SALT = 36434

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
