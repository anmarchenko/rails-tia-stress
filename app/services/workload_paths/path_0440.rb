# frozen_string_literal: true

module WorkloadPaths
  class Path0440
    INDEX = 440
    MODEL_OFFSETS = [73, 126, 106, 66, 109, 45, 82, 39].freeze
    SALT = 63086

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
