# frozen_string_literal: true

module WorkloadPaths
  class Path1396
    INDEX = 1396
    MODEL_OFFSETS = [41, 148, 180, 110, 171, 107, 183, 15, 190, 195, 44].freeze
    SALT = 48342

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
