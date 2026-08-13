# frozen_string_literal: true

module WorkloadPaths
  class Path0707
    INDEX = 707
    MODEL_OFFSETS = [183, 31, 179, 20, 4, 189, 71, 106, 88].freeze
    SALT = 64014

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
