# frozen_string_literal: true

module WorkloadPaths
  class Path5416
    INDEX = 5416
    MODEL_OFFSETS = [15, 149, 109, 8, 191, 24, 118, 103].freeze
    SALT = 93285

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
