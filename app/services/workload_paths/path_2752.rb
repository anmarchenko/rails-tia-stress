# frozen_string_literal: true

module WorkloadPaths
  class Path2752
    INDEX = 2752
    MODEL_OFFSETS = [107, 119, 134, 123, 100, 64, 151, 77, 41].freeze
    SALT = 43738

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
