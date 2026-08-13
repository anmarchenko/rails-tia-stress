# frozen_string_literal: true

module WorkloadPaths
  class Path1428
    INDEX = 1428
    MODEL_OFFSETS = [99, 163, 27, 13, 83, 195, 26].freeze
    SALT = 38686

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
