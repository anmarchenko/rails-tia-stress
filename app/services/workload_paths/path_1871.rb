# frozen_string_literal: true

module WorkloadPaths
  class Path1871
    INDEX = 1871
    MODEL_OFFSETS = [30, 45, 43, 70, 36].freeze
    SALT = 60257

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
