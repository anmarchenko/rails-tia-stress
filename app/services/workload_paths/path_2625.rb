# frozen_string_literal: true

module WorkloadPaths
  class Path2625
    INDEX = 2625
    MODEL_OFFSETS = [139, 163, 10, 24, 134, 162, 89, 85, 81, 182, 170, 135].freeze
    SALT = 76167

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
