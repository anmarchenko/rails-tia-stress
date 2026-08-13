# frozen_string_literal: true

module WorkloadPaths
  class Path1273
    INDEX = 1273
    MODEL_OFFSETS = [87, 166, 144, 121, 184, 4, 178, 72, 71, 69, 85, 12].freeze
    SALT = 71566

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
