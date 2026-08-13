# frozen_string_literal: true

module WorkloadPaths
  class Path0119
    INDEX = 119
    MODEL_OFFSETS = [147, 39, 28, 35, 118, 79, 2, 197, 38, 52].freeze
    SALT = 66450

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
