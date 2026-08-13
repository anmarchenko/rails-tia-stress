# frozen_string_literal: true

module WorkloadPaths
  class Path2042
    INDEX = 2042
    MODEL_OFFSETS = [166, 28, 32, 145, 41, 114, 164, 64, 113, 153, 42, 72].freeze
    SALT = 61858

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
