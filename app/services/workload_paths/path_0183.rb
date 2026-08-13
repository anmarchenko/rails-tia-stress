# frozen_string_literal: true

module WorkloadPaths
  class Path0183
    INDEX = 183
    MODEL_OFFSETS = [182, 9, 71, 84, 86].freeze
    SALT = 32055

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
