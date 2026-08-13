# frozen_string_literal: true

module WorkloadPaths
  class Path4434
    INDEX = 4434
    MODEL_OFFSETS = [16, 10, 75, 1, 119, 105, 33].freeze
    SALT = 78727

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
