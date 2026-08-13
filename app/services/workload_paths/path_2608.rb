# frozen_string_literal: true

module WorkloadPaths
  class Path2608
    INDEX = 2608
    MODEL_OFFSETS = [39, 23, 199, 59, 53, 144, 84, 96, 7, 178].freeze
    SALT = 71179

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
