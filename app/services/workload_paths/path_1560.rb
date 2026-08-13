# frozen_string_literal: true

module WorkloadPaths
  class Path1560
    INDEX = 1560
    MODEL_OFFSETS = [3, 11, 115, 140, 121, 83, 168, 159, 99, 169].freeze
    SALT = 96294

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
