# frozen_string_literal: true

module WorkloadPaths
  class Path0222
    INDEX = 222
    MODEL_OFFSETS = [62, 182, 21, 5, 142, 147, 41].freeze
    SALT = 26668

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
