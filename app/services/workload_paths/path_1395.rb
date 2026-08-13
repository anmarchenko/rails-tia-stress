# frozen_string_literal: true

module WorkloadPaths
  class Path1395
    INDEX = 1395
    MODEL_OFFSETS = [135, 194, 138, 5, 115, 155, 175, 177, 19, 189].freeze
    SALT = 19689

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
