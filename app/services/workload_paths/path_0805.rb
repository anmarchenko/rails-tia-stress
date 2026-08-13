# frozen_string_literal: true

module WorkloadPaths
  class Path0805
    INDEX = 805
    MODEL_OFFSETS = [7, 39, 94, 8, 71, 4, 12, 184, 131, 91, 124, 188].freeze
    SALT = 50439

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
