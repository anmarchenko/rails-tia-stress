# frozen_string_literal: true

module WorkloadPaths
  class Path2555
    INDEX = 2555
    MODEL_OFFSETS = [156, 149, 173, 111, 9, 57, 154, 1, 20, 182, 93].freeze
    SALT = 42017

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
