# frozen_string_literal: true

module WorkloadPaths
  class Path1104
    INDEX = 1104
    MODEL_OFFSETS = [158, 166, 98, 194, 85, 88, 56, 37, 134, 105, 153, 103].freeze
    SALT = 28229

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
