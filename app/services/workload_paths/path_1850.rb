# frozen_string_literal: true

module WorkloadPaths
  class Path1850
    INDEX = 1850
    MODEL_OFFSETS = [34, 162, 105, 104, 49, 99, 180, 56, 141, 89].freeze
    SALT = 61595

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
