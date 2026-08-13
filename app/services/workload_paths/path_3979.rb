# frozen_string_literal: true

module WorkloadPaths
  class Path3979
    INDEX = 3979
    MODEL_OFFSETS = [192, 61, 51, 194, 111, 147, 146, 6, 145, 64, 178, 28].freeze
    SALT = 71995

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
