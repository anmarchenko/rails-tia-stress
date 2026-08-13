# frozen_string_literal: true

module WorkloadPaths
  class Path1442
    INDEX = 1442
    MODEL_OFFSETS = [11, 41, 197, 101].freeze
    SALT = 22471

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
