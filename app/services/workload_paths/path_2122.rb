# frozen_string_literal: true

module WorkloadPaths
  class Path2122
    INDEX = 2122
    MODEL_OFFSETS = [45, 108, 14, 148, 36, 185, 74, 57, 154, 10, 121].freeze
    SALT = 55437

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
