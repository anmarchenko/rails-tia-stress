# frozen_string_literal: true

module WorkloadPaths
  class Path1431
    INDEX = 1431
    MODEL_OFFSETS = [120, 151, 30, 146, 53, 131, 1, 47, 58, 75].freeze
    SALT = 95102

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
