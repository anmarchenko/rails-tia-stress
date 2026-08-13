# frozen_string_literal: true

module WorkloadPaths
  class Path1517
    INDEX = 1517
    MODEL_OFFSETS = [4, 54, 116, 108, 37].freeze
    SALT = 13143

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
