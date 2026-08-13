# frozen_string_literal: true

module WorkloadPaths
  class Path3332
    INDEX = 3332
    MODEL_OFFSETS = [80, 133, 113, 18, 5, 198, 131].freeze
    SALT = 93536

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
