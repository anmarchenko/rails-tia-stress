# frozen_string_literal: true

module WorkloadPaths
  class Path5296
    INDEX = 5296
    MODEL_OFFSETS = [48, 73, 138, 102, 95, 81, 69, 79].freeze
    SALT = 25179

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
