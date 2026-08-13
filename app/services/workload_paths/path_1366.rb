# frozen_string_literal: true

module WorkloadPaths
  class Path1366
    INDEX = 1366
    MODEL_OFFSETS = [174, 4, 42, 183, 191, 103, 165].freeze
    SALT = 82836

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
