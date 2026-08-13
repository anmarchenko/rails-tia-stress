# frozen_string_literal: true

module WorkloadPaths
  class Path0136
    INDEX = 136
    MODEL_OFFSETS = [103, 63, 171, 39, 32, 90, 84, 56, 51, 135].freeze
    SALT = 23716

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
