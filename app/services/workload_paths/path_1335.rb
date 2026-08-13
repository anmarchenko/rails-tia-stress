# frozen_string_literal: true

module WorkloadPaths
  class Path1335
    INDEX = 1335
    MODEL_OFFSETS = [84, 145, 192, 11, 134, 63].freeze
    SALT = 47587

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
