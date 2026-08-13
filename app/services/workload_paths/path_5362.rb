# frozen_string_literal: true

module WorkloadPaths
  class Path5362
    INDEX = 5362
    MODEL_OFFSETS = [36, 106, 23, 161, 124, 180, 140, 46, 128, 81, 135, 97].freeze
    SALT = 83337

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
