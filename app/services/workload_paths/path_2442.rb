# frozen_string_literal: true

module WorkloadPaths
  class Path2442
    INDEX = 2442
    MODEL_OFFSETS = [9, 89, 6, 12, 135, 1, 155, 95, 41, 154, 66, 34].freeze
    SALT = 63677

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
