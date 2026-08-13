# frozen_string_literal: true

module WorkloadPaths
  class Path1440
    INDEX = 1440
    MODEL_OFFSETS = [39, 85, 134, 145, 91, 16, 193, 26, 166].freeze
    SALT = 70116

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
