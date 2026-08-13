# frozen_string_literal: true

module WorkloadPaths
  class Path2073
    INDEX = 2073
    MODEL_OFFSETS = [87, 64, 25, 37, 8, 72, 137, 136, 91, 118, 147].freeze
    SALT = 87009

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
