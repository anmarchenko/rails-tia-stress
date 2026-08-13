# frozen_string_literal: true

module WorkloadPaths
  class Path1646
    INDEX = 1646
    MODEL_OFFSETS = [45, 74, 2, 118, 46, 197, 181, 98, 69, 135, 18, 192].freeze
    SALT = 72376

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
