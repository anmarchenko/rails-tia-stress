# frozen_string_literal: true

module WorkloadPaths
  class Path1479
    INDEX = 1479
    MODEL_OFFSETS = [186, 78, 56, 32, 96, 38, 11, 159, 158, 57].freeze
    SALT = 95282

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
