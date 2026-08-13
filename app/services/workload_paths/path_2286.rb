# frozen_string_literal: true

module WorkloadPaths
  class Path2286
    INDEX = 2286
    MODEL_OFFSETS = [72, 85, 61, 48, 27, 171, 81, 123, 33, 47, 150].freeze
    SALT = 71801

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
