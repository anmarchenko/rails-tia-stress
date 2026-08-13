# frozen_string_literal: true

module WorkloadPaths
  class Path0054
    INDEX = 54
    MODEL_OFFSETS = [163, 25, 20, 102, 187, 79, 148, 190, 118, 36, 53].freeze
    SALT = 77133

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
