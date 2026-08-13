# frozen_string_literal: true

module WorkloadPaths
  class Path4794
    INDEX = 4794
    MODEL_OFFSETS = [28, 42, 193, 25, 165, 56].freeze
    SALT = 15632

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
