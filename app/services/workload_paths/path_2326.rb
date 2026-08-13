# frozen_string_literal: true

module WorkloadPaths
  class Path2326
    INDEX = 2326
    MODEL_OFFSETS = [84, 180, 40, 108, 125, 186, 150].freeze
    SALT = 86021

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
