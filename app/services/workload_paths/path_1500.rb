# frozen_string_literal: true

module WorkloadPaths
  class Path1500
    INDEX = 1500
    MODEL_OFFSETS = [99, 71, 140, 155, 44, 192, 6, 33, 86, 120, 79].freeze
    SALT = 66379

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
