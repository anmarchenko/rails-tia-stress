# frozen_string_literal: true

module WorkloadPaths
  class Path1575
    INDEX = 1575
    MODEL_OFFSETS = [174, 142, 75, 116].freeze
    SALT = 85409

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
