# frozen_string_literal: true

module WorkloadPaths
  class Path0583
    INDEX = 583
    MODEL_OFFSETS = [102, 42, 182, 15, 66, 148].freeze
    SALT = 90357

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
