# frozen_string_literal: true

module WorkloadPaths
  class Path1711
    INDEX = 1711
    MODEL_OFFSETS = [120, 63, 134, 118, 112, 11, 8, 110, 113, 100].freeze
    SALT = 53852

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
