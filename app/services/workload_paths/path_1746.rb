# frozen_string_literal: true

module WorkloadPaths
  class Path1746
    INDEX = 1746
    MODEL_OFFSETS = [1, 55, 3, 104, 197, 43, 118, 106, 185, 145, 32, 93].freeze
    SALT = 60698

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
