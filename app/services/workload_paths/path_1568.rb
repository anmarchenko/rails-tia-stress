# frozen_string_literal: true

module WorkloadPaths
  class Path1568
    INDEX = 1568
    MODEL_OFFSETS = [20, 56, 73, 86, 81, 197, 182, 179, 167].freeze
    SALT = 70642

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
