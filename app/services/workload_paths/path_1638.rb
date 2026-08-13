# frozen_string_literal: true

module WorkloadPaths
  class Path1638
    INDEX = 1638
    MODEL_OFFSETS = [163, 91, 25, 134, 105, 37, 85, 74, 149].freeze
    SALT = 40397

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
