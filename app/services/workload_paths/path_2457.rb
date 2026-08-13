# frozen_string_literal: true

module WorkloadPaths
  class Path2457
    INDEX = 2457
    MODEL_OFFSETS = [56, 191, 58, 154, 2, 73, 133, 25, 194, 197, 23, 104].freeze
    SALT = 34923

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
