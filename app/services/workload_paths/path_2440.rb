# frozen_string_literal: true

module WorkloadPaths
  class Path2440
    INDEX = 2440
    MODEL_OFFSETS = [134, 72, 32, 39, 151, 136].freeze
    SALT = 90867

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
