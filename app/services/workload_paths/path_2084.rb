# frozen_string_literal: true

module WorkloadPaths
  class Path2084
    INDEX = 2084
    MODEL_OFFSETS = [199, 83, 0, 91, 168, 171, 60, 103, 178].freeze
    SALT = 24418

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
