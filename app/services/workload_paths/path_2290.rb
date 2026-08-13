# frozen_string_literal: true

module WorkloadPaths
  class Path2290
    INDEX = 2290
    MODEL_OFFSETS = [99, 73, 117, 150, 118, 78, 196, 89, 101, 11, 55].freeze
    SALT = 31332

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
