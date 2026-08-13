# frozen_string_literal: true

module WorkloadPaths
  class Path5372
    INDEX = 5372
    MODEL_OFFSETS = [151, 166, 171, 140, 176, 105, 133, 48, 95, 130].freeze
    SALT = 10780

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
