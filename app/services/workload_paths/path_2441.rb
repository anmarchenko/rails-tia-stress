# frozen_string_literal: true

module WorkloadPaths
  class Path2441
    INDEX = 2441
    MODEL_OFFSETS = [40, 195, 27, 44, 141, 56, 53, 6, 149, 5, 73, 59].freeze
    SALT = 49837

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
