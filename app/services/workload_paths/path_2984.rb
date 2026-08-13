# frozen_string_literal: true

module WorkloadPaths
  class Path2984
    INDEX = 2984
    MODEL_OFFSETS = [73, 145, 40, 183, 55, 62, 162, 127, 44, 157].freeze
    SALT = 55139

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
