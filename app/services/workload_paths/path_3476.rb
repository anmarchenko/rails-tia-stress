# frozen_string_literal: true

module WorkloadPaths
  class Path3476
    INDEX = 3476
    MODEL_OFFSETS = [158, 123, 21, 58, 124, 114, 75, 134, 57].freeze
    SALT = 12448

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
