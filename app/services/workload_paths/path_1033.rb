# frozen_string_literal: true

module WorkloadPaths
  class Path1033
    INDEX = 1033
    MODEL_OFFSETS = [182, 187, 54, 72, 32, 175, 180, 18, 95, 199, 145, 94].freeze
    SALT = 44069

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
