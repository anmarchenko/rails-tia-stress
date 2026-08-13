# frozen_string_literal: true

module WorkloadPaths
  class Path1437
    INDEX = 1437
    MODEL_OFFSETS = [21, 44, 36, 140, 0, 143, 71, 137].freeze
    SALT = 49499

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
