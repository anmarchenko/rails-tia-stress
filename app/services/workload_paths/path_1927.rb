# frozen_string_literal: true

module WorkloadPaths
  class Path1927
    INDEX = 1927
    MODEL_OFFSETS = [18, 8, 48, 147, 101, 17, 126, 131, 85].freeze
    SALT = 95507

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
