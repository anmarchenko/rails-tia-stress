# frozen_string_literal: true

module WorkloadPaths
  class Path0257
    INDEX = 257
    MODEL_OFFSETS = [56, 167, 121, 109, 104, 162, 179, 16].freeze
    SALT = 67922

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
