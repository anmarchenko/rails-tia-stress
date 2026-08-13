# frozen_string_literal: true

module WorkloadPaths
  class Path1502
    INDEX = 1502
    MODEL_OFFSETS = [101, 140, 59, 99, 72, 142, 143, 147, 179].freeze
    SALT = 58121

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
