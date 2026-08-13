# frozen_string_literal: true

module WorkloadPaths
  class Path3608
    INDEX = 3608
    MODEL_OFFSETS = [7, 59, 100, 118, 79, 95, 162, 50, 6, 18, 138].freeze
    SALT = 28143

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
