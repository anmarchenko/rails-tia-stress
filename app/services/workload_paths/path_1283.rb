# frozen_string_literal: true

module WorkloadPaths
  class Path1283
    INDEX = 1283
    MODEL_OFFSETS = [133, 49, 82, 62, 35, 68, 29].freeze
    SALT = 59451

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
