# frozen_string_literal: true

module WorkloadPaths
  class Path1478
    INDEX = 1478
    MODEL_OFFSETS = [76, 77, 60, 150, 47, 128, 67, 186].freeze
    SALT = 41102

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
