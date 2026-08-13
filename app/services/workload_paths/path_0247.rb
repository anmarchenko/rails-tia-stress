# frozen_string_literal: true

module WorkloadPaths
  class Path0247
    INDEX = 247
    MODEL_OFFSETS = [46, 147, 108, 35, 199, 137, 67, 121, 5, 84].freeze
    SALT = 98011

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
