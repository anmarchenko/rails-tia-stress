# frozen_string_literal: true

module WorkloadPaths
  class Path2231
    INDEX = 2231
    MODEL_OFFSETS = [85, 1, 185, 158, 48, 125, 24, 178, 54, 165, 30, 16].freeze
    SALT = 36436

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
