# frozen_string_literal: true

module WorkloadPaths
  class Path5480
    INDEX = 5480
    MODEL_OFFSETS = [24, 33, 126, 59, 31, 111, 125, 95, 79, 159, 19, 47].freeze
    SALT = 75372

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
