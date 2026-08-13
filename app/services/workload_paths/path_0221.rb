# frozen_string_literal: true

module WorkloadPaths
  class Path0221
    INDEX = 221
    MODEL_OFFSETS = [151, 197, 13, 20].freeze
    SALT = 80185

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
