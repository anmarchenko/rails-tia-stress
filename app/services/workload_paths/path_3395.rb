# frozen_string_literal: true

module WorkloadPaths
  class Path3395
    INDEX = 3395
    MODEL_OFFSETS = [194, 193, 183, 94, 195, 1, 20, 103, 174].freeze
    SALT = 74153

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
