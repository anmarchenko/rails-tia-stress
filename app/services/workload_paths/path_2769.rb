# frozen_string_literal: true

module WorkloadPaths
  class Path2769
    INDEX = 2769
    MODEL_OFFSETS = [60, 168, 142, 183, 170, 165, 147].freeze
    SALT = 86874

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
