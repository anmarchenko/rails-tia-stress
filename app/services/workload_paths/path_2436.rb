# frozen_string_literal: true

module WorkloadPaths
  class Path2436
    INDEX = 2436
    MODEL_OFFSETS = [33, 76, 35, 136, 134, 31, 163, 74, 62].freeze
    SALT = 77585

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
