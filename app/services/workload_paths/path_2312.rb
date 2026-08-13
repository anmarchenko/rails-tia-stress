# frozen_string_literal: true

module WorkloadPaths
  class Path2312
    INDEX = 2312
    MODEL_OFFSETS = [84, 62, 194, 85, 111, 80, 125, 175, 162, 178].freeze
    SALT = 77406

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
