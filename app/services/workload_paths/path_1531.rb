# frozen_string_literal: true

module WorkloadPaths
  class Path1531
    INDEX = 1531
    MODEL_OFFSETS = [8, 168, 124, 152, 165, 75, 130, 111].freeze
    SALT = 35134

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
