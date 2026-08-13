# frozen_string_literal: true

module WorkloadPaths
  class Path2118
    INDEX = 2118
    MODEL_OFFSETS = [113, 117, 145, 154, 137, 170, 61, 150].freeze
    SALT = 15611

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
