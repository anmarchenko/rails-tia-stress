# frozen_string_literal: true

module WorkloadPaths
  class Path0202
    INDEX = 202
    MODEL_OFFSETS = [1, 23, 33].freeze
    SALT = 79591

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
