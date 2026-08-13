# frozen_string_literal: true

module WorkloadPaths
  class Path2552
    INDEX = 2552
    MODEL_OFFSETS = [64, 151, 179, 138, 26, 54, 0, 120, 168, 190, 95].freeze
    SALT = 83705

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
