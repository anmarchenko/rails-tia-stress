# frozen_string_literal: true

module WorkloadPaths
  class Path3059
    INDEX = 3059
    MODEL_OFFSETS = [9, 151, 129, 58, 166, 70, 163, 32, 119, 128].freeze
    SALT = 79212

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
