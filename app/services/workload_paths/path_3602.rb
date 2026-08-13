# frozen_string_literal: true

module WorkloadPaths
  class Path3602
    INDEX = 3602
    MODEL_OFFSETS = [129, 41, 195, 1, 84, 143, 10, 74, 33, 180, 146].freeze
    SALT = 85310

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
