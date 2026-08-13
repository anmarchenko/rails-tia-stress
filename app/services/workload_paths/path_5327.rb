# frozen_string_literal: true

module WorkloadPaths
  class Path5327
    INDEX = 5327
    MODEL_OFFSETS = [94, 126, 188, 189, 143, 140, 82].freeze
    SALT = 83907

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
