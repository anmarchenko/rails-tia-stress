# frozen_string_literal: true

module WorkloadPaths
  class Path0506
    INDEX = 506
    MODEL_OFFSETS = [30, 138, 81, 94, 106, 105].freeze
    SALT = 42682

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
