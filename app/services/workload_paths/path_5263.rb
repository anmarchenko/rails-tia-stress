# frozen_string_literal: true

module WorkloadPaths
  class Path5263
    INDEX = 5263
    MODEL_OFFSETS = [51, 136, 62, 146, 38, 119].freeze
    SALT = 93025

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
