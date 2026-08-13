# frozen_string_literal: true

module WorkloadPaths
  class Path0373
    INDEX = 373
    MODEL_OFFSETS = [165, 9, 143, 172, 168, 108, 134, 107, 131].freeze
    SALT = 61685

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
