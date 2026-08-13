# frozen_string_literal: true

module WorkloadPaths
  class Path3413
    INDEX = 3413
    MODEL_OFFSETS = [112, 28, 199, 123, 51, 27, 12, 68, 116].freeze
    SALT = 23045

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
