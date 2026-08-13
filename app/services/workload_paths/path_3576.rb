# frozen_string_literal: true

module WorkloadPaths
  class Path3576
    INDEX = 3576
    MODEL_OFFSETS = [48, 169, 102, 69, 33, 175, 142, 106].freeze
    SALT = 72548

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
