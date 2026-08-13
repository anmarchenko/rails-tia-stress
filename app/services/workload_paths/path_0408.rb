# frozen_string_literal: true

module WorkloadPaths
  class Path0408
    INDEX = 408
    MODEL_OFFSETS = [36, 119, 108, 7, 195, 183, 21, 141, 19].freeze
    SALT = 74491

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
