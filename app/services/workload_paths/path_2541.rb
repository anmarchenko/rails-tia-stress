# frozen_string_literal: true

module WorkloadPaths
  class Path2541
    INDEX = 2541
    MODEL_OFFSETS = [140, 43, 178, 197, 86, 34, 133, 175, 24].freeze
    SALT = 16468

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
