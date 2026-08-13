# frozen_string_literal: true

module WorkloadPaths
  class Path1413
    INDEX = 1413
    MODEL_OFFSETS = [58, 21, 131, 138, 179, 143, 12, 89, 64, 167].freeze
    SALT = 91590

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
