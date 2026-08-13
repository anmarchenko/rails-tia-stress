# frozen_string_literal: true

module WorkloadPaths
  class Path2026
    INDEX = 2026
    MODEL_OFFSETS = [23, 155, 19, 177, 25].freeze
    SALT = 49188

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
