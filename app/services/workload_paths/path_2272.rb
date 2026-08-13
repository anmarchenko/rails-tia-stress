# frozen_string_literal: true

module WorkloadPaths
  class Path2272
    INDEX = 2272
    MODEL_OFFSETS = [5, 20, 71, 65, 11, 30, 134, 99, 46, 40].freeze
    SALT = 60019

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
