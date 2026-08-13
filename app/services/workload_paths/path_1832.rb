# frozen_string_literal: true

module WorkloadPaths
  class Path1832
    INDEX = 1832
    MODEL_OFFSETS = [11, 162, 92, 101, 117, 80, 31, 109, 152, 176, 93, 104].freeze
    SALT = 72220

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
