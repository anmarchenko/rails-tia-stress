# frozen_string_literal: true

module WorkloadPaths
  class Path1935
    INDEX = 1935
    MODEL_OFFSETS = [148, 6, 26, 157, 132, 134].freeze
    SALT = 45158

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
