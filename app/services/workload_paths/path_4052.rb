# frozen_string_literal: true

module WorkloadPaths
  class Path4052
    INDEX = 4052
    MODEL_OFFSETS = [86, 5, 113, 4, 51, 14, 2, 101, 81, 198, 48, 47].freeze
    SALT = 14359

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
