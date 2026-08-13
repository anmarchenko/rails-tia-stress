# frozen_string_literal: true

module WorkloadPaths
  class Path0806
    INDEX = 806
    MODEL_OFFSETS = [113, 11, 5, 8, 190, 63, 78, 34, 197, 57].freeze
    SALT = 20177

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
