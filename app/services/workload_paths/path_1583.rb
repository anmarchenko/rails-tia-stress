# frozen_string_literal: true

module WorkloadPaths
  class Path1583
    INDEX = 1583
    MODEL_OFFSETS = [182, 71, 179, 132, 157, 125, 107, 86, 60, 23, 155, 133].freeze
    SALT = 90587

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
