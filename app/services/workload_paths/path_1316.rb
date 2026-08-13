# frozen_string_literal: true

module WorkloadPaths
  class Path1316
    INDEX = 1316
    MODEL_OFFSETS = [15, 35, 174, 49, 98, 99, 45, 147, 115, 85, 113, 52].freeze
    SALT = 76016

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
