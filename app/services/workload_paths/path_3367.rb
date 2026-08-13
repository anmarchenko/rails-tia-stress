# frozen_string_literal: true

module WorkloadPaths
  class Path3367
    INDEX = 3367
    MODEL_OFFSETS = [78, 193, 58, 125, 56, 187, 115, 82, 166].freeze
    SALT = 90930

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
