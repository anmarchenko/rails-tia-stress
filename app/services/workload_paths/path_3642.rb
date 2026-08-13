# frozen_string_literal: true

module WorkloadPaths
  class Path3642
    INDEX = 3642
    MODEL_OFFSETS = [65, 19, 61, 7, 13, 157, 66, 41, 146].freeze
    SALT = 45290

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
