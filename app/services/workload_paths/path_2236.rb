# frozen_string_literal: true

module WorkloadPaths
  class Path2236
    INDEX = 2236
    MODEL_OFFSETS = [44, 160, 35, 33, 142, 16, 99, 147, 15, 196].freeze
    SALT = 39216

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
