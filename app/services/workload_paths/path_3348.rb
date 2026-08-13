# frozen_string_literal: true

module WorkloadPaths
  class Path3348
    INDEX = 3348
    MODEL_OFFSETS = [97, 108, 73, 187, 147].freeze
    SALT = 42072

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
