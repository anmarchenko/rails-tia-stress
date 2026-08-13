# frozen_string_literal: true

module WorkloadPaths
  class Path3049
    INDEX = 3049
    MODEL_OFFSETS = [58, 85, 182, 48].freeze
    SALT = 81091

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
