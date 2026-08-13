# frozen_string_literal: true

module WorkloadPaths
  class Path3674
    INDEX = 3674
    MODEL_OFFSETS = [46, 73, 45, 37, 151, 14, 42].freeze
    SALT = 71758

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
