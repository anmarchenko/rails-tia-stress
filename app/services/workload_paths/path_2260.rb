# frozen_string_literal: true

module WorkloadPaths
  class Path2260
    INDEX = 2260
    MODEL_OFFSETS = [7, 133, 99, 27, 59, 18, 92, 24, 61, 72, 183].freeze
    SALT = 15008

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
