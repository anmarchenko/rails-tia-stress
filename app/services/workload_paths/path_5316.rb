# frozen_string_literal: true

module WorkloadPaths
  class Path5316
    INDEX = 5316
    MODEL_OFFSETS = [30, 96, 10, 195, 101, 115, 92, 146, 42].freeze
    SALT = 75398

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
