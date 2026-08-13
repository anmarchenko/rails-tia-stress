# frozen_string_literal: true

module WorkloadPaths
  class Path5107
    INDEX = 5107
    MODEL_OFFSETS = [124, 2, 12, 8, 166, 50, 106, 84, 80, 191, 97, 120].freeze
    SALT = 36330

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
