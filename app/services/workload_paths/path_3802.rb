# frozen_string_literal: true

module WorkloadPaths
  class Path3802
    INDEX = 3802
    MODEL_OFFSETS = [120, 1, 96, 51, 62, 55, 195].freeze
    SALT = 67832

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
