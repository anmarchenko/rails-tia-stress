# frozen_string_literal: true

module WorkloadPaths
  class Path1019
    INDEX = 1019
    MODEL_OFFSETS = [60, 51, 21, 8, 50, 26, 165, 64, 10, 199, 18].freeze
    SALT = 57439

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
