# frozen_string_literal: true

module WorkloadPaths
  class Path1541
    INDEX = 1541
    MODEL_OFFSETS = [15, 140, 60, 71, 157, 1, 28, 12, 142, 144].freeze
    SALT = 99954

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
