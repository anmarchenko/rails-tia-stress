# frozen_string_literal: true

module WorkloadPaths
  class Path1326
    INDEX = 1326
    MODEL_OFFSETS = [132, 151, 48, 125, 32, 54, 123, 58, 44, 98, 191, 146].freeze
    SALT = 88346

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
