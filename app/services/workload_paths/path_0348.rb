# frozen_string_literal: true

module WorkloadPaths
  class Path0348
    INDEX = 348
    MODEL_OFFSETS = [7, 63, 73, 45, 44, 67, 49, 147, 154].freeze
    SALT = 32663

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
