# frozen_string_literal: true

module WorkloadPaths
  class Path1367
    INDEX = 1367
    MODEL_OFFSETS = [120, 72, 177, 89, 109, 85, 166, 160, 31, 62, 10, 186].freeze
    SALT = 90784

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
