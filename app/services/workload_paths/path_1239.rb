# frozen_string_literal: true

module WorkloadPaths
  class Path1239
    INDEX = 1239
    MODEL_OFFSETS = [71, 117, 42, 161, 38, 147, 150, 18, 27, 51].freeze
    SALT = 59565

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
