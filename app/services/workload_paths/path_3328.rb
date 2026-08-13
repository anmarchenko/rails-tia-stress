# frozen_string_literal: true

module WorkloadPaths
  class Path3328
    INDEX = 3328
    MODEL_OFFSETS = [127, 196, 4, 85, 55, 75].freeze
    SALT = 38483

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
