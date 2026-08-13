# frozen_string_literal: true

module WorkloadPaths
  class Path3241
    INDEX = 3241
    MODEL_OFFSETS = [181, 40, 103, 175, 39, 73, 116, 67, 188].freeze
    SALT = 27009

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
