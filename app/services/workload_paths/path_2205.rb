# frozen_string_literal: true

module WorkloadPaths
  class Path2205
    INDEX = 2205
    MODEL_OFFSETS = [29, 141, 4, 90, 79, 98, 132, 166, 64].freeze
    SALT = 74292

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
