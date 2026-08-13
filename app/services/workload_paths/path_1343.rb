# frozen_string_literal: true

module WorkloadPaths
  class Path1343
    INDEX = 1343
    MODEL_OFFSETS = [142, 150, 49, 36, 86, 43, 122, 197].freeze
    SALT = 88020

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
