# frozen_string_literal: true

module WorkloadPaths
  class Path5476
    INDEX = 5476
    MODEL_OFFSETS = [6, 65, 0, 131, 199, 61, 36, 75, 118, 91, 160, 180].freeze
    SALT = 20349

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
