# frozen_string_literal: true

module WorkloadPaths
  class Path5675
    INDEX = 5675
    MODEL_OFFSETS = [143, 127, 48, 32, 180, 103, 50, 163, 11, 71, 74].freeze
    SALT = 38970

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
