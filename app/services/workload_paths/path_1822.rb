# frozen_string_literal: true

module WorkloadPaths
  class Path1822
    INDEX = 1822
    MODEL_OFFSETS = [95, 181, 21, 29, 167, 137, 78, 197, 128, 158, 84, 53].freeze
    SALT = 42347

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
