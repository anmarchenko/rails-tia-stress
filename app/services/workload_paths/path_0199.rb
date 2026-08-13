# frozen_string_literal: true

module WorkloadPaths
  class Path0199
    INDEX = 199
    MODEL_OFFSETS = [198, 50, 7, 86, 165, 68, 94, 127, 191, 141, 103].freeze
    SALT = 23770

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
