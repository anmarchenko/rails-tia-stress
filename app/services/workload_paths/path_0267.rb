# frozen_string_literal: true

module WorkloadPaths
  class Path0267
    INDEX = 267
    MODEL_OFFSETS = [70, 197, 58, 199, 152, 20, 154, 66, 175].freeze
    SALT = 24535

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
