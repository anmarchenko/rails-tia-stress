# frozen_string_literal: true

module WorkloadPaths
  class Path5433
    INDEX = 5433
    MODEL_OFFSETS = [70, 103, 81, 109, 44, 57, 131, 95, 32, 148, 113].freeze
    SALT = 55115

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
