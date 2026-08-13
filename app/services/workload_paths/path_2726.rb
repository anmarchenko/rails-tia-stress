# frozen_string_literal: true

module WorkloadPaths
  class Path2726
    INDEX = 2726
    MODEL_OFFSETS = [124, 34, 71, 60, 133, 108, 50, 59, 135, 125].freeze
    SALT = 58707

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
