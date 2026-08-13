# frozen_string_literal: true

module WorkloadPaths
  class Path2284
    INDEX = 2284
    MODEL_OFFSETS = [193, 83, 1, 113, 76, 142, 71, 77, 51, 91, 2].freeze
    SALT = 63342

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
