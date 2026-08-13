# frozen_string_literal: true

module WorkloadPaths
  class Path2148
    INDEX = 2148
    MODEL_OFFSETS = [32, 58, 147, 137, 18, 96, 140, 155, 170].freeze
    SALT = 58830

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
