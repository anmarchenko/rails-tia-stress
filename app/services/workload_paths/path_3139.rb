# frozen_string_literal: true

module WorkloadPaths
  class Path3139
    INDEX = 3139
    MODEL_OFFSETS = [124, 83, 49, 33, 65, 79, 147, 6, 138, 131, 9].freeze
    SALT = 78106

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
