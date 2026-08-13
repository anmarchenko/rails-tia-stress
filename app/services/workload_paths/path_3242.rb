# frozen_string_literal: true

module WorkloadPaths
  class Path3242
    INDEX = 3242
    MODEL_OFFSETS = [41, 105, 154, 95, 124, 83, 23, 130, 136, 147].freeze
    SALT = 47611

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
