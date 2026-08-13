# frozen_string_literal: true

module WorkloadPaths
  class Path3463
    INDEX = 3463
    MODEL_OFFSETS = [103, 108, 62, 162, 85, 173, 64, 36, 17, 32, 95, 28].freeze
    SALT = 83304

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
