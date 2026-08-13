# frozen_string_literal: true

module WorkloadPaths
  class Path1804
    INDEX = 1804
    MODEL_OFFSETS = [143, 6, 89, 147, 178, 3, 127, 74, 146].freeze
    SALT = 58547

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
