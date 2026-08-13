# frozen_string_literal: true

module WorkloadPaths
  class Path2929
    INDEX = 2929
    MODEL_OFFSETS = [175, 102, 158, 41, 54, 178, 12, 111, 50, 128, 77, 166].freeze
    SALT = 94972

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
