# frozen_string_literal: true

module WorkloadPaths
  class Path0541
    INDEX = 541
    MODEL_OFFSETS = [52, 147, 140, 45, 3, 71, 156, 2, 116, 111].freeze
    SALT = 64560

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
