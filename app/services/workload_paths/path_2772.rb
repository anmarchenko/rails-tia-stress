# frozen_string_literal: true

module WorkloadPaths
  class Path2772
    INDEX = 2772
    MODEL_OFFSETS = [10, 127, 94, 171, 136, 75, 87, 51, 74].freeze
    SALT = 14225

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
