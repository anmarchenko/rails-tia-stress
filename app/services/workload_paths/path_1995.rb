# frozen_string_literal: true

module WorkloadPaths
  class Path1995
    INDEX = 1995
    MODEL_OFFSETS = [13, 165, 194, 97, 30, 52, 145, 141, 164, 106, 168, 105].freeze
    SALT = 43987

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
