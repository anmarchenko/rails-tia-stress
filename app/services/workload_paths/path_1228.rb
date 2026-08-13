# frozen_string_literal: true

module WorkloadPaths
  class Path1228
    INDEX = 1228
    MODEL_OFFSETS = [107, 7, 27, 38, 77, 72, 73, 2, 197].freeze
    SALT = 16076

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
