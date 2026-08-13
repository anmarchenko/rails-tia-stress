# frozen_string_literal: true

module WorkloadPaths
  class Path2373
    INDEX = 2373
    MODEL_OFFSETS = [94, 189, 90, 120, 43, 155, 71, 172, 163, 123, 119, 115].freeze
    SALT = 82533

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
