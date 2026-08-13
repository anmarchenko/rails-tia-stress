# frozen_string_literal: true

module WorkloadPaths
  class Path0425
    INDEX = 425
    MODEL_OFFSETS = [24, 8, 120, 132, 89, 54, 104].freeze
    SALT = 86851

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
