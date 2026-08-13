# frozen_string_literal: true

module WorkloadPaths
  class Path2434
    INDEX = 2434
    MODEL_OFFSETS = [62, 190, 33, 59, 160, 18, 144, 176, 23].freeze
    SALT = 32485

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
