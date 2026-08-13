# frozen_string_literal: true

module WorkloadPaths
  class Path1525
    INDEX = 1525
    MODEL_OFFSETS = [1, 10, 142, 52, 14, 115, 109, 64, 124, 102].freeze
    SALT = 51975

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
