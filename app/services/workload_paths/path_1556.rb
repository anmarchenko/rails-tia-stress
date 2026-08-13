# frozen_string_literal: true

module WorkloadPaths
  class Path1556
    INDEX = 1556
    MODEL_OFFSETS = [67, 57, 140, 125, 155, 128, 7, 93, 112, 54].freeze
    SALT = 31322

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
