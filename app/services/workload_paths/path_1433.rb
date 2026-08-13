# frozen_string_literal: true

module WorkloadPaths
  class Path1433
    INDEX = 1433
    MODEL_OFFSETS = [41, 75, 117, 32].freeze
    SALT = 35167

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
