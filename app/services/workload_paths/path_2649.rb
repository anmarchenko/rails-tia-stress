# frozen_string_literal: true

module WorkloadPaths
  class Path2649
    INDEX = 2649
    MODEL_OFFSETS = [19, 135, 16, 67, 169, 60, 66, 48].freeze
    SALT = 34681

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
