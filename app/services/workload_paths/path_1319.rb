# frozen_string_literal: true

module WorkloadPaths
  class Path1319
    INDEX = 1319
    MODEL_OFFSETS = [40, 15, 187, 106, 118, 86, 109, 6, 32, 42, 199].freeze
    SALT = 92882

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
