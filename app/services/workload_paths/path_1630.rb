# frozen_string_literal: true

module WorkloadPaths
  class Path1630
    INDEX = 1630
    MODEL_OFFSETS = [120, 162, 183, 133, 142, 93, 29, 69, 76].freeze
    SALT = 95026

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
