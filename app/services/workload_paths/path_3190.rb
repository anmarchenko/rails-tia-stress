# frozen_string_literal: true

module WorkloadPaths
  class Path3190
    INDEX = 3190
    MODEL_OFFSETS = [90, 126, 33, 189, 39, 138, 172, 75, 113].freeze
    SALT = 73221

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
