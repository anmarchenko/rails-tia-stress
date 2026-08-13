# frozen_string_literal: true

module WorkloadPaths
  class Path1748
    INDEX = 1748
    MODEL_OFFSETS = [11, 194, 126, 171, 48, 4, 37, 183, 170, 147, 46, 111].freeze
    SALT = 58734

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
