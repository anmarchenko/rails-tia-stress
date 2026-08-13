# frozen_string_literal: true

module WorkloadPaths
  class Path0750
    INDEX = 750
    MODEL_OFFSETS = [7, 190, 43, 149, 30, 38, 95, 42, 79].freeze
    SALT = 60236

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
