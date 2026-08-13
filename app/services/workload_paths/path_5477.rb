# frozen_string_literal: true

module WorkloadPaths
  class Path5477
    INDEX = 5477
    MODEL_OFFSETS = [170, 131, 53, 148, 120, 76, 127].freeze
    SALT = 85929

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
