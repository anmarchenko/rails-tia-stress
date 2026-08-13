# frozen_string_literal: true

module WorkloadPaths
  class Path0394
    INDEX = 394
    MODEL_OFFSETS = [134, 193, 99, 85, 128, 164, 165].freeze
    SALT = 69500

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
