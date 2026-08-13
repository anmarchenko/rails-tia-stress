# frozen_string_literal: true

module WorkloadPaths
  class Path2638
    INDEX = 2638
    MODEL_OFFSETS = [183, 193, 37, 197, 52, 85, 65, 194, 124, 16, 40].freeze
    SALT = 35791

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
