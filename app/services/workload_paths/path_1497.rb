# frozen_string_literal: true

module WorkloadPaths
  class Path1497
    INDEX = 1497
    MODEL_OFFSETS = [34, 168, 135, 179, 160, 96, 86].freeze
    SALT = 13845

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
