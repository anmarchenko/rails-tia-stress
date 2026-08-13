# frozen_string_literal: true

module WorkloadPaths
  class Path5373
    INDEX = 5373
    MODEL_OFFSETS = [58, 40, 100, 172, 109, 134].freeze
    SALT = 25256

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
