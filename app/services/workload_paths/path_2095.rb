# frozen_string_literal: true

module WorkloadPaths
  class Path2095
    INDEX = 2095
    MODEL_OFFSETS = [81, 73, 52, 137, 47, 129, 18, 94, 61, 63, 179].freeze
    SALT = 24726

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
