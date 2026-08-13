# frozen_string_literal: true

module WorkloadPaths
  class Path3564
    INDEX = 3564
    MODEL_OFFSETS = [96, 163, 180, 88, 76, 194, 133, 188].freeze
    SALT = 75722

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
