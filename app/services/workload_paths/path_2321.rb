# frozen_string_literal: true

module WorkloadPaths
  class Path2321
    INDEX = 2321
    MODEL_OFFSETS = [71, 101, 156, 199, 120, 85, 56, 42].freeze
    SALT = 35239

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
