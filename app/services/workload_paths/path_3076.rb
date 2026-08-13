# frozen_string_literal: true

module WorkloadPaths
  class Path3076
    INDEX = 3076
    MODEL_OFFSETS = [86, 131, 163, 75, 90, 119, 61, 37].freeze
    SALT = 73824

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
