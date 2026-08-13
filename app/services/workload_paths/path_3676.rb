# frozen_string_literal: true

module WorkloadPaths
  class Path3676
    INDEX = 3676
    MODEL_OFFSETS = [72, 79, 48, 146, 0, 2, 51, 75, 117, 74, 93].freeze
    SALT = 63482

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
