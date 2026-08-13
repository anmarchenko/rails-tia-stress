# frozen_string_literal: true

module WorkloadPaths
  class Path4636
    INDEX = 4636
    MODEL_OFFSETS = [176, 177, 28, 35, 135, 21, 90, 124, 131, 115].freeze
    SALT = 40653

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
