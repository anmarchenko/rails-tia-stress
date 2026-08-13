# frozen_string_literal: true

module WorkloadPaths
  class Path1456
    INDEX = 1456
    MODEL_OFFSETS = [18, 89, 55, 115, 83, 54, 61, 87, 125].freeze
    SALT = 39144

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
