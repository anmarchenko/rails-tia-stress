# frozen_string_literal: true

module WorkloadPaths
  class Path5710
    INDEX = 5710
    MODEL_OFFSETS = [174, 79, 147, 184, 26, 133, 150, 138, 109, 163, 199, 112].freeze
    SALT = 25035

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
