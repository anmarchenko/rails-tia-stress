# frozen_string_literal: true

module WorkloadPaths
  class Path2561
    INDEX = 2561
    MODEL_OFFSETS = [116, 193, 89, 107, 160, 137, 66, 120, 124, 144].freeze
    SALT = 28316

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
