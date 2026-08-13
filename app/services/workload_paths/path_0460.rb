# frozen_string_literal: true

module WorkloadPaths
  class Path0460
    INDEX = 460
    MODEL_OFFSETS = [73, 110, 85, 179, 59, 160, 1, 0, 37, 84].freeze
    SALT = 53291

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
