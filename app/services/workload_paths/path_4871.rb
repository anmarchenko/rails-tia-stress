# frozen_string_literal: true

module WorkloadPaths
  class Path4871
    INDEX = 4871
    MODEL_OFFSETS = [33, 175, 105, 152, 71, 59, 127, 70, 179, 94, 43, 86].freeze
    SALT = 98498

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
