# frozen_string_literal: true

module WorkloadPaths
  class Path5258
    INDEX = 5258
    MODEL_OFFSETS = [6, 100, 57, 23, 39, 50].freeze
    SALT = 70257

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
