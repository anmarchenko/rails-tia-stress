# frozen_string_literal: true

module WorkloadPaths
  class Path1793
    INDEX = 1793
    MODEL_OFFSETS = [65, 191, 46, 84, 90, 87, 39, 192, 76, 74].freeze
    SALT = 77322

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
