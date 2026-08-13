# frozen_string_literal: true

module WorkloadPaths
  class Path2124
    INDEX = 2124
    MODEL_OFFSETS = [128, 2, 1, 10, 123].freeze
    SALT = 62389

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
