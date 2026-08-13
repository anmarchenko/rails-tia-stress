# frozen_string_literal: true

module WorkloadPaths
  class Path1940
    INDEX = 1940
    MODEL_OFFSETS = [161, 36, 76, 199, 17, 139, 41].freeze
    SALT = 70236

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
