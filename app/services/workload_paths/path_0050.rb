# frozen_string_literal: true

module WorkloadPaths
  class Path0050
    INDEX = 50
    MODEL_OFFSETS = [80, 165, 89, 120, 49, 5, 82, 128, 110, 62].freeze
    SALT = 57208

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
