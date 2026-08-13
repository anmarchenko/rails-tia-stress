# frozen_string_literal: true

module WorkloadPaths
  class Path2496
    INDEX = 2496
    MODEL_OFFSETS = [176, 105, 7, 38, 17, 100, 89, 174, 4, 95, 5, 102].freeze
    SALT = 70505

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
