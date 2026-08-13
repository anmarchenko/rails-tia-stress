# frozen_string_literal: true

module WorkloadPaths
  class Path1421
    INDEX = 1421
    MODEL_OFFSETS = [91, 41, 158, 42, 22, 90, 20, 84].freeze
    SALT = 68434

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
