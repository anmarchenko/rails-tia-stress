# frozen_string_literal: true

module WorkloadPaths
  class Path5465
    INDEX = 5465
    MODEL_OFFSETS = [64, 91, 61, 123, 99, 194, 165].freeze
    SALT = 24485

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
