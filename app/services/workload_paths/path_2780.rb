# frozen_string_literal: true

module WorkloadPaths
  class Path2780
    INDEX = 2780
    MODEL_OFFSETS = [59, 100, 31, 71, 133, 140, 173, 179, 74, 119, 37].freeze
    SALT = 31225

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
