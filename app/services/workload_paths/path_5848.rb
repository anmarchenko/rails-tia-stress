# frozen_string_literal: true

module WorkloadPaths
  class Path5848
    INDEX = 5848
    MODEL_OFFSETS = [51, 50, 136, 30, 182, 47, 29, 123, 119].freeze
    SALT = 52053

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
