# frozen_string_literal: true

module WorkloadPaths
  class Path1378
    INDEX = 1378
    MODEL_OFFSETS = [130, 90, 120, 177, 42, 14, 2, 87, 182, 118, 54].freeze
    SALT = 86186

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
