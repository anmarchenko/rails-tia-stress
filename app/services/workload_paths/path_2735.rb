# frozen_string_literal: true

module WorkloadPaths
  class Path2735
    INDEX = 2735
    MODEL_OFFSETS = [79, 76, 140, 46, 147, 134, 30, 97, 123, 132, 73].freeze
    SALT = 48300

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
