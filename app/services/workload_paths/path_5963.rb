# frozen_string_literal: true

module WorkloadPaths
  class Path5963
    INDEX = 5963
    MODEL_OFFSETS = [162, 140, 57, 14, 79, 123, 28, 142, 194, 141, 31].freeze
    SALT = 75193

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
