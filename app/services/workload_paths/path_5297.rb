# frozen_string_literal: true

module WorkloadPaths
  class Path5297
    INDEX = 5297
    MODEL_OFFSETS = [113, 4, 3, 24, 1, 175, 25, 96, 86, 158].freeze
    SALT = 39833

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
