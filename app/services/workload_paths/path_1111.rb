# frozen_string_literal: true

module WorkloadPaths
  class Path1111
    INDEX = 1111
    MODEL_OFFSETS = [148, 110, 108, 182, 128, 104, 37].freeze
    SALT = 41396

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
