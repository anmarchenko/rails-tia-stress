# frozen_string_literal: true

module WorkloadPaths
  class Path0308
    INDEX = 308
    MODEL_OFFSETS = [169, 185, 74, 163, 118, 107, 92, 31, 126, 48].freeze
    SALT = 54051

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
