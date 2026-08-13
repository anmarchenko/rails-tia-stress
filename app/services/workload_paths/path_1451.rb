# frozen_string_literal: true

module WorkloadPaths
  class Path1451
    INDEX = 1451
    MODEL_OFFSETS = [6, 56, 50, 40, 159, 123, 16, 102, 117, 41, 65].freeze
    SALT = 33758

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
