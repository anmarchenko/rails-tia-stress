# frozen_string_literal: true

module WorkloadPaths
  class Path5805
    INDEX = 5805
    MODEL_OFFSETS = [147, 4, 179, 178, 65, 161, 129].freeze
    SALT = 78858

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
