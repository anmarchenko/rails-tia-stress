# frozen_string_literal: true

module WorkloadPaths
  class Path2064
    INDEX = 2064
    MODEL_OFFSETS = [165, 194, 103, 55, 108, 68, 158, 79, 135, 63, 90].freeze
    SALT = 57271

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
