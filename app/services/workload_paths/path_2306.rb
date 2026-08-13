# frozen_string_literal: true

module WorkloadPaths
  class Path2306
    INDEX = 2306
    MODEL_OFFSETS = [89, 119, 105, 53, 165, 83].freeze
    SALT = 79080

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
