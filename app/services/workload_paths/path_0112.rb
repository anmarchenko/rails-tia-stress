# frozen_string_literal: true

module WorkloadPaths
  class Path0112
    INDEX = 112
    MODEL_OFFSETS = [33, 9, 111, 62, 25, 67, 179, 16, 58, 146, 89].freeze
    SALT = 40401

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
