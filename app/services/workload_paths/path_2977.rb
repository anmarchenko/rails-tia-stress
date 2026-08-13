# frozen_string_literal: true

module WorkloadPaths
  class Path2977
    INDEX = 2977
    MODEL_OFFSETS = [188, 39, 177, 63, 79, 71, 194, 176, 30].freeze
    SALT = 44190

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
