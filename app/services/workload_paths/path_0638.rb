# frozen_string_literal: true

module WorkloadPaths
  class Path0638
    INDEX = 638
    MODEL_OFFSETS = [20, 74, 37, 197, 23].freeze
    SALT = 35926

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
