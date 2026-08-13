# frozen_string_literal: true

module WorkloadPaths
  class Path0476
    INDEX = 476
    MODEL_OFFSETS = [90, 75, 40, 47, 152, 71, 197, 131, 67, 149].freeze
    SALT = 95158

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
