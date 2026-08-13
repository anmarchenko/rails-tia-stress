# frozen_string_literal: true

module WorkloadPaths
  class Path5377
    INDEX = 5377
    MODEL_OFFSETS = [192, 140, 88, 16, 176, 61, 13, 31, 56].freeze
    SALT = 74380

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
