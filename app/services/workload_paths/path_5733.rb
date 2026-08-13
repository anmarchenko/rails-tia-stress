# frozen_string_literal: true

module WorkloadPaths
  class Path5733
    INDEX = 5733
    MODEL_OFFSETS = [194, 1, 132, 195, 124, 182, 16, 2, 74].freeze
    SALT = 76523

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
