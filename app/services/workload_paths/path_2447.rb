# frozen_string_literal: true

module WorkloadPaths
  class Path2447
    INDEX = 2447
    MODEL_OFFSETS = [30, 94, 147, 45, 188, 58, 61, 33, 17, 46, 195, 8].freeze
    SALT = 12039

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
