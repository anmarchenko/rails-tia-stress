# frozen_string_literal: true

module WorkloadPaths
  class Path2970
    INDEX = 2970
    MODEL_OFFSETS = [180, 38, 103, 196, 75, 155, 171, 140, 169].freeze
    SALT = 58017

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
