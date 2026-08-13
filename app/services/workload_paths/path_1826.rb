# frozen_string_literal: true

module WorkloadPaths
  class Path1826
    INDEX = 1826
    MODEL_OFFSETS = [25, 146, 189, 166, 149, 6, 158, 8, 182, 16, 76, 34].freeze
    SALT = 61318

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
