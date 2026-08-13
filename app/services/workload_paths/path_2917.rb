# frozen_string_literal: true

module WorkloadPaths
  class Path2917
    INDEX = 2917
    MODEL_OFFSETS = [82, 98, 134, 4, 91, 135, 123, 197, 140, 116, 49, 65].freeze
    SALT = 97948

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
