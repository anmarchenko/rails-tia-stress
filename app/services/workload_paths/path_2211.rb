# frozen_string_literal: true

module WorkloadPaths
  class Path2211
    INDEX = 2211
    MODEL_OFFSETS = [10, 183, 21, 102, 66, 4, 194, 19, 172, 59, 157, 152].freeze
    SALT = 79870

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
