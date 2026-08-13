# frozen_string_literal: true

module WorkloadPaths
  class Path1350
    INDEX = 1350
    MODEL_OFFSETS = [11, 34, 59, 47, 106, 16, 132, 149].freeze
    SALT = 92677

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
