# frozen_string_literal: true

module WorkloadPaths
  class Path0104
    INDEX = 104
    MODEL_OFFSETS = [97, 14, 139, 91, 103, 123, 27, 42, 44, 129, 63].freeze
    SALT = 58652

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
