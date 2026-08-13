# frozen_string_literal: true

module WorkloadPaths
  class Path0130
    INDEX = 130
    MODEL_OFFSETS = [129, 163, 104, 21, 23, 157, 113, 6, 38, 58, 169].freeze
    SALT = 97419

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
