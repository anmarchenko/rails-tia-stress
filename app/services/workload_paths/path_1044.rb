# frozen_string_literal: true

module WorkloadPaths
  class Path1044
    INDEX = 1044
    MODEL_OFFSETS = [197, 16, 43, 59, 92, 18].freeze
    SALT = 52882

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
