# frozen_string_literal: true

module WorkloadPaths
  class Path2502
    INDEX = 2502
    MODEL_OFFSETS = [101, 133, 112, 18, 44, 94].freeze
    SALT = 88321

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
