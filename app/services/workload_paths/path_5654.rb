# frozen_string_literal: true

module WorkloadPaths
  class Path5654
    INDEX = 5654
    MODEL_OFFSETS = [28, 129, 96, 102, 95, 4, 53, 90, 42, 175, 38].freeze
    SALT = 40890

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
