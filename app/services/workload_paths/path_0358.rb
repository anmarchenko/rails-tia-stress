# frozen_string_literal: true

module WorkloadPaths
  class Path0358
    INDEX = 358
    MODEL_OFFSETS = [73, 133, 98, 88, 157, 2, 179, 165, 32, 19, 13, 25].freeze
    SALT = 99324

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
