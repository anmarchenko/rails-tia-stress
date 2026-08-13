# frozen_string_literal: true

module WorkloadPaths
  class Path1138
    INDEX = 1138
    MODEL_OFFSETS = [3, 52, 14, 35, 31, 38, 7, 137, 74].freeze
    SALT = 52561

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
