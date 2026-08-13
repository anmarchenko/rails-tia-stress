# frozen_string_literal: true

module WorkloadPaths
  class Path1734
    INDEX = 1734
    MODEL_OFFSETS = [85, 94, 79, 184, 60, 93, 180, 80, 14, 133, 29, 164].freeze
    SALT = 46358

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
