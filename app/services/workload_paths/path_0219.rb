# frozen_string_literal: true

module WorkloadPaths
  class Path0219
    INDEX = 219
    MODEL_OFFSETS = [190, 171, 96, 18, 8, 115, 51, 93].freeze
    SALT = 33079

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
