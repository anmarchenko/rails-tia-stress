# frozen_string_literal: true

module WorkloadPaths
  class Path1236
    INDEX = 1236
    MODEL_OFFSETS = [33, 170, 94, 72, 194, 26, 0, 71, 115, 35].freeze
    SALT = 33034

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
