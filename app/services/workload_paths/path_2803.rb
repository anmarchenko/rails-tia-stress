# frozen_string_literal: true

module WorkloadPaths
  class Path2803
    INDEX = 2803
    MODEL_OFFSETS = [161, 69, 2, 126, 147, 23, 119, 113, 49, 89, 92].freeze
    SALT = 99791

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
