# frozen_string_literal: true

module WorkloadPaths
  class Path0534
    INDEX = 534
    MODEL_OFFSETS = [62, 61, 146, 23, 109, 43, 133, 41, 186].freeze
    SALT = 63385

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
