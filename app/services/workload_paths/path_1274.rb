# frozen_string_literal: true

module WorkloadPaths
  class Path1274
    INDEX = 1274
    MODEL_OFFSETS = [123, 37, 175, 181, 148, 149, 103, 118, 72, 73, 113].freeze
    SALT = 82741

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
