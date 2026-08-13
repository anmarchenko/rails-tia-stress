# frozen_string_literal: true

module WorkloadPaths
  class Path3420
    INDEX = 3420
    MODEL_OFFSETS = [19, 102, 33, 75, 100, 182, 145, 59, 194, 170, 199, 155].freeze
    SALT = 93017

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
