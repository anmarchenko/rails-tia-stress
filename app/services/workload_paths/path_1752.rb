# frozen_string_literal: true

module WorkloadPaths
  class Path1752
    INDEX = 1752
    MODEL_OFFSETS = [189, 162, 121, 38, 130, 151, 150].freeze
    SALT = 70808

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
