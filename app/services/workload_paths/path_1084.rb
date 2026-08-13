# frozen_string_literal: true

module WorkloadPaths
  class Path1084
    INDEX = 1084
    MODEL_OFFSETS = [99, 140, 54, 83, 151, 39, 17, 55, 124, 164, 117].freeze
    SALT = 89065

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
