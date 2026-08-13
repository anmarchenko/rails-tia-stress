# frozen_string_literal: true

module WorkloadPaths
  class Path0124
    INDEX = 124
    MODEL_OFFSETS = [108, 172, 123, 4, 149, 179, 138, 196, 177, 42, 18].freeze
    SALT = 93051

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
