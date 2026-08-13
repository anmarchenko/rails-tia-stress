# frozen_string_literal: true

module WorkloadPaths
  class Path5768
    INDEX = 5768
    MODEL_OFFSETS = [29, 183, 96, 167, 111, 166, 194, 125, 7, 59].freeze
    SALT = 82910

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
