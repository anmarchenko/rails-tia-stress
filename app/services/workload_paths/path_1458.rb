# frozen_string_literal: true

module WorkloadPaths
  class Path1458
    INDEX = 1458
    MODEL_OFFSETS = [24, 57, 123, 76, 180, 197, 79, 11, 32, 8, 118, 80].freeze
    SALT = 69762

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
