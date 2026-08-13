# frozen_string_literal: true

module WorkloadPaths
  class Path2860
    INDEX = 2860
    MODEL_OFFSETS = [68, 59, 89, 174, 186, 37, 50, 178, 3, 167, 16].freeze
    SALT = 10891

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
