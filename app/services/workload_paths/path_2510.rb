# frozen_string_literal: true

module WorkloadPaths
  class Path2510
    INDEX = 2510
    MODEL_OFFSETS = [188, 152, 155, 146, 157, 75, 89, 140, 109, 101].freeze
    SALT = 85935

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
