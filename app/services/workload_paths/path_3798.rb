# frozen_string_literal: true

module WorkloadPaths
  class Path3798
    INDEX = 3798
    MODEL_OFFSETS = [38, 94, 83, 1, 158, 130, 188, 124, 31, 197, 148].freeze
    SALT = 38135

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
