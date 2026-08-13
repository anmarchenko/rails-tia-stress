# frozen_string_literal: true

module WorkloadPaths
  class Path2798
    INDEX = 2798
    MODEL_OFFSETS = [49, 80, 17, 115, 96, 52, 63, 133, 197].freeze
    SALT = 92176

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
