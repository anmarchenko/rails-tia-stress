# frozen_string_literal: true

module WorkloadPaths
  class Path1434
    INDEX = 1434
    MODEL_OFFSETS = [91, 60, 41, 87, 108, 23, 33, 186, 59].freeze
    SALT = 13140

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
