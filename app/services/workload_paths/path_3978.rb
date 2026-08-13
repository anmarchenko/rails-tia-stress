# frozen_string_literal: true

module WorkloadPaths
  class Path3978
    INDEX = 3978
    MODEL_OFFSETS = [1, 3, 15, 130, 177, 57, 165, 124].freeze
    SALT = 16732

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
