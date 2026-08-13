# frozen_string_literal: true

module WorkloadPaths
  class Path4334
    INDEX = 4334
    MODEL_OFFSETS = [133, 8, 29, 118, 168, 120].freeze
    SALT = 95108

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
