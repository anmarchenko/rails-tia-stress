# frozen_string_literal: true

module WorkloadPaths
  class Path2821
    INDEX = 2821
    MODEL_OFFSETS = [20, 76, 124, 100, 167, 162, 106, 123].freeze
    SALT = 93808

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
