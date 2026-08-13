# frozen_string_literal: true

module WorkloadPaths
  class Path2598
    INDEX = 2598
    MODEL_OFFSETS = [96, 97, 84, 24, 131, 19, 18, 197, 144, 77, 41].freeze
    SALT = 58087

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
