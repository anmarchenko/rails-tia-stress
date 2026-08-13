# frozen_string_literal: true

module WorkloadPaths
  class Path0520
    INDEX = 520
    MODEL_OFFSETS = [10, 119, 185, 191, 63].freeze
    SALT = 11876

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
