# frozen_string_literal: true

module WorkloadPaths
  class Path1018
    INDEX = 1018
    MODEL_OFFSETS = [195, 69, 15, 43, 119, 5, 17, 147, 140, 104, 194, 151].freeze
    SALT = 19844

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
