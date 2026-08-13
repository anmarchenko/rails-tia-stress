# frozen_string_literal: true

module WorkloadPaths
  class Path0321
    INDEX = 321
    MODEL_OFFSETS = [167, 3, 13, 120, 157, 54, 165].freeze
    SALT = 95917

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
