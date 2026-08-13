# frozen_string_literal: true

module WorkloadPaths
  class Path1407
    INDEX = 1407
    MODEL_OFFSETS = [141, 170, 127, 98, 44, 79, 6, 111, 140, 67].freeze
    SALT = 38887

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
