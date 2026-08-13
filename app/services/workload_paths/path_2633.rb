# frozen_string_literal: true

module WorkloadPaths
  class Path2633
    INDEX = 2633
    MODEL_OFFSETS = [150, 3, 8, 163, 7, 49, 31, 32, 155, 120].freeze
    SALT = 74494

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
