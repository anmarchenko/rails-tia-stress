# frozen_string_literal: true

module WorkloadPaths
  class Path1814
    INDEX = 1814
    MODEL_OFFSETS = [54, 137, 13, 164, 103, 165, 114, 89, 46, 183, 179, 15].freeze
    SALT = 71207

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
