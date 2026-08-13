# frozen_string_literal: true

module WorkloadPaths
  class Path3685
    INDEX = 3685
    MODEL_OFFSETS = [7, 183, 85, 73, 0, 84, 131, 18, 188, 57, 23].freeze
    SALT = 41838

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
