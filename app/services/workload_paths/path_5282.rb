# frozen_string_literal: true

module WorkloadPaths
  class Path5282
    INDEX = 5282
    MODEL_OFFSETS = [109, 80, 188, 171, 11, 14, 54, 1, 81, 95].freeze
    SALT = 48900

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
