# frozen_string_literal: true

module WorkloadPaths
  class Path4255
    INDEX = 4255
    MODEL_OFFSETS = [54, 98, 44, 125, 123, 34, 180].freeze
    SALT = 88026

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
