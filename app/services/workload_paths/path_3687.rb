# frozen_string_literal: true

module WorkloadPaths
  class Path3687
    INDEX = 3687
    MODEL_OFFSETS = [24, 112, 41, 199, 86].freeze
    SALT = 71372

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
