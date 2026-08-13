# frozen_string_literal: true

module WorkloadPaths
  class Path0563
    INDEX = 563
    MODEL_OFFSETS = [123, 70, 149, 162, 113, 167, 40, 63, 184, 147, 52].freeze
    SALT = 48731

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
