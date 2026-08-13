# frozen_string_literal: true

module WorkloadPaths
  class Path2951
    INDEX = 2951
    MODEL_OFFSETS = [93, 197, 76, 16, 188, 80, 171, 119, 120, 150, 24].freeze
    SALT = 70912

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
