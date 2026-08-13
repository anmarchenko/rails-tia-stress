# frozen_string_literal: true

module WorkloadPaths
  class Path1001
    INDEX = 1001
    MODEL_OFFSETS = [10, 113, 125, 35, 194, 8, 124, 189, 47, 0, 119, 109].freeze
    SALT = 37557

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
