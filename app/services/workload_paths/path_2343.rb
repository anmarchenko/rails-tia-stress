# frozen_string_literal: true

module WorkloadPaths
  class Path2343
    INDEX = 2343
    MODEL_OFFSETS = [68, 156, 193, 148, 141, 147, 9, 142, 98, 86, 71].freeze
    SALT = 93502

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
