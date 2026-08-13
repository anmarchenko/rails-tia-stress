# frozen_string_literal: true

module WorkloadPaths
  class Path1272
    INDEX = 1272
    MODEL_OFFSETS = [33, 68, 193, 55, 185, 197, 110, 24, 196, 71].freeze
    SALT = 17262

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
