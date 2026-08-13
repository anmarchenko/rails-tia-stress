# frozen_string_literal: true

module WorkloadPaths
  class Path5144
    INDEX = 5144
    MODEL_OFFSETS = [105, 44, 153, 22, 63, 144, 119, 120, 163, 117, 143].freeze
    SALT = 79193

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
