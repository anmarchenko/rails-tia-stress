# frozen_string_literal: true

module WorkloadPaths
  class Path3488
    INDEX = 3488
    MODEL_OFFSETS = [87, 179, 67, 111, 85, 8, 160, 135, 107, 141, 188, 93].freeze
    SALT = 50674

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
