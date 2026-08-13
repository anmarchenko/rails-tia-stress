# frozen_string_literal: true

module WorkloadPaths
  class Path5040
    INDEX = 5040
    MODEL_OFFSETS = [50, 39, 150, 38, 140, 44, 193, 63, 124].freeze
    SALT = 92965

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
