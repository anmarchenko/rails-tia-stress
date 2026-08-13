# frozen_string_literal: true

module WorkloadPaths
  class Path2234
    INDEX = 2234
    MODEL_OFFSETS = [164, 147, 23, 33, 74, 64, 153, 176, 180, 48, 128].freeze
    SALT = 17340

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
