# frozen_string_literal: true

module WorkloadPaths
  class Path3677
    INDEX = 3677
    MODEL_OFFSETS = [122, 42, 194, 66, 51, 76, 193, 133, 102].freeze
    SALT = 91683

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
