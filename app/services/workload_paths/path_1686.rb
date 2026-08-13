# frozen_string_literal: true

module WorkloadPaths
  class Path1686
    INDEX = 1686
    MODEL_OFFSETS = [123, 140, 72, 147, 21, 94, 85, 144].freeze
    SALT = 59057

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
