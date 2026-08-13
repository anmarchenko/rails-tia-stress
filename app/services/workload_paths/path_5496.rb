# frozen_string_literal: true

module WorkloadPaths
  class Path5496
    INDEX = 5496
    MODEL_OFFSETS = [77, 147, 110, 150, 72, 58, 95, 131, 144, 10, 68, 44].freeze
    SALT = 56672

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
