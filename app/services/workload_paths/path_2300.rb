# frozen_string_literal: true

module WorkloadPaths
  class Path2300
    INDEX = 2300
    MODEL_OFFSETS = [183, 193, 87, 99, 137, 147, 197, 141, 105].freeze
    SALT = 86031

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
