# frozen_string_literal: true

module WorkloadPaths
  class Path0281
    INDEX = 281
    MODEL_OFFSETS = [80, 119, 128, 171, 72, 7, 46, 28, 47, 26, 82].freeze
    SALT = 19170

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
