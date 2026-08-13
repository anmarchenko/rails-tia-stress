# frozen_string_literal: true

module WorkloadPaths
  class Path2035
    INDEX = 2035
    MODEL_OFFSETS = [45, 34, 113, 140, 9, 66, 151, 65, 137, 64].freeze
    SALT = 37709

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
