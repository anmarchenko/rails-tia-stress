# frozen_string_literal: true

module WorkloadPaths
  class Path1409
    INDEX = 1409
    MODEL_OFFSETS = [108, 109, 10, 170, 120, 133, 149, 101, 89, 169, 59, 8].freeze
    SALT = 54003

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
