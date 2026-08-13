# frozen_string_literal: true

module WorkloadPaths
  class Path4432
    INDEX = 4432
    MODEL_OFFSETS = [55, 120, 7, 71, 42, 100, 31, 79, 124, 24, 5, 51].freeze
    SALT = 47313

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
