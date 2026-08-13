# frozen_string_literal: true

module WorkloadPaths
  class Path2470
    INDEX = 2470
    MODEL_OFFSETS = [15, 140, 189, 35, 183, 69, 167, 122, 12, 80, 20, 166].freeze
    SALT = 33050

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
