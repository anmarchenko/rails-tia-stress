# frozen_string_literal: true

module WorkloadPaths
  class Path3861
    INDEX = 3861
    MODEL_OFFSETS = [147, 134, 15, 95, 7, 108, 60, 11, 184, 185, 93].freeze
    SALT = 58513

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
