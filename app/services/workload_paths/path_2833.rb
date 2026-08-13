# frozen_string_literal: true

module WorkloadPaths
  class Path2833
    INDEX = 2833
    MODEL_OFFSETS = [5, 171, 138, 38, 54, 14, 111, 76, 55, 32, 42, 128].freeze
    SALT = 37739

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
