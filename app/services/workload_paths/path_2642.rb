# frozen_string_literal: true

module WorkloadPaths
  class Path2642
    INDEX = 2642
    MODEL_OFFSETS = [54, 55, 127, 3, 101, 128, 4, 44, 41, 158].freeze
    SALT = 37997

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
