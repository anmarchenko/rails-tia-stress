# frozen_string_literal: true

module WorkloadPaths
  class Path1281
    INDEX = 1281
    MODEL_OFFSETS = [109, 96, 180, 61, 80, 45, 125, 93, 82, 174, 168].freeze
    SALT = 82023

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
