# frozen_string_literal: true

module WorkloadPaths
  class Path4758
    INDEX = 4758
    MODEL_OFFSETS = [148, 112, 157, 147, 84, 142, 64, 129].freeze
    SALT = 15025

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
