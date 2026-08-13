# frozen_string_literal: true

module WorkloadPaths
  class Path1445
    INDEX = 1445
    MODEL_OFFSETS = [68, 155, 51, 44, 96, 103, 160, 89].freeze
    SALT = 85430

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
