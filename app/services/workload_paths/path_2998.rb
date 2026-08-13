# frozen_string_literal: true

module WorkloadPaths
  class Path2998
    INDEX = 2998
    MODEL_OFFSETS = [104, 113, 159, 197, 101, 61, 54, 80, 154, 155].freeze
    SALT = 69538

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
