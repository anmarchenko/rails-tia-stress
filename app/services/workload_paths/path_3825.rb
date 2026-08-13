# frozen_string_literal: true

module WorkloadPaths
  class Path3825
    INDEX = 3825
    MODEL_OFFSETS = [65, 133, 114, 195, 125, 24, 101].freeze
    SALT = 28010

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
