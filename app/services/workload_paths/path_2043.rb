# frozen_string_literal: true

module WorkloadPaths
  class Path2043
    INDEX = 2043
    MODEL_OFFSETS = [154, 185, 92, 108, 12, 93, 80, 110, 42, 163].freeze
    SALT = 95679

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
