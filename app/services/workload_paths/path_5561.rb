# frozen_string_literal: true

module WorkloadPaths
  class Path5561
    INDEX = 5561
    MODEL_OFFSETS = [2, 190, 160, 124, 135, 125, 75, 71, 74, 89].freeze
    SALT = 64674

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
