# frozen_string_literal: true

module WorkloadPaths
  class Path1762
    INDEX = 1762
    MODEL_OFFSETS = [178, 78, 119, 85, 68, 149, 2, 161].freeze
    SALT = 16225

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
