# frozen_string_literal: true

module WorkloadPaths
  class Path3447
    INDEX = 3447
    MODEL_OFFSETS = [197, 79, 11, 46, 18, 68, 72, 28, 53, 58, 177, 49].freeze
    SALT = 16734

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
