# frozen_string_literal: true

module WorkloadPaths
  class Path1473
    INDEX = 1473
    MODEL_OFFSETS = [1, 96, 72, 178].freeze
    SALT = 91074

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
