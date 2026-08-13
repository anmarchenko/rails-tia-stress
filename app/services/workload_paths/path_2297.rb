# frozen_string_literal: true

module WorkloadPaths
  class Path2297
    INDEX = 2297
    MODEL_OFFSETS = [157, 132, 138, 96, 69, 41, 113, 29].freeze
    SALT = 71762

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
