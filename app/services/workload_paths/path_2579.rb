# frozen_string_literal: true

module WorkloadPaths
  class Path2579
    INDEX = 2579
    MODEL_OFFSETS = [101, 64, 185, 169, 15, 23, 19, 178, 121, 80, 66, 170].freeze
    SALT = 25257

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
