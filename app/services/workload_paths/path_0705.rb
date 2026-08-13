# frozen_string_literal: true

module WorkloadPaths
  class Path0705
    INDEX = 705
    MODEL_OFFSETS = [31, 96, 102, 27, 104, 8, 66, 13, 56, 144, 58].freeze
    SALT = 68545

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
