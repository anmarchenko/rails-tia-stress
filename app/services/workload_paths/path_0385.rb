# frozen_string_literal: true

module WorkloadPaths
  class Path0385
    INDEX = 385
    MODEL_OFFSETS = [86, 130, 57, 184, 67, 147, 142, 96, 5].freeze
    SALT = 18591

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
