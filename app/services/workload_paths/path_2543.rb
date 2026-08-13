# frozen_string_literal: true

module WorkloadPaths
  class Path2543
    INDEX = 2543
    MODEL_OFFSETS = [115, 38, 196, 142, 10, 198, 43, 197].freeze
    SALT = 90197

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
