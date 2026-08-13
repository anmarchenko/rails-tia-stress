# frozen_string_literal: true

module WorkloadPaths
  class Path2918
    INDEX = 2918
    MODEL_OFFSETS = [64, 178, 103, 102, 148, 170, 27, 120, 25, 117, 105, 57].freeze
    SALT = 17771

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
