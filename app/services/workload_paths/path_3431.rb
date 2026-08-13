# frozen_string_literal: true

module WorkloadPaths
  class Path3431
    INDEX = 3431
    MODEL_OFFSETS = [149, 30, 85, 99, 125, 187, 86, 26].freeze
    SALT = 55844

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
