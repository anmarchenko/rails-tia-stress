# frozen_string_literal: true

module WorkloadPaths
  class Path1941
    INDEX = 1941
    MODEL_OFFSETS = [126, 30, 177, 144, 69, 194, 162, 140, 16, 4, 50, 176].freeze
    SALT = 45366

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
