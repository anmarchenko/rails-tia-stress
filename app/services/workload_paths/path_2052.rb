# frozen_string_literal: true

module WorkloadPaths
  class Path2052
    INDEX = 2052
    MODEL_OFFSETS = [51, 77, 164, 0, 182, 12, 151, 74].freeze
    SALT = 70077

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
