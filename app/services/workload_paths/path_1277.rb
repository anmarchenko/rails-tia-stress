# frozen_string_literal: true

module WorkloadPaths
  class Path1277
    INDEX = 1277
    MODEL_OFFSETS = [176, 76, 166, 143, 107].freeze
    SALT = 61151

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
