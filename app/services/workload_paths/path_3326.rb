# frozen_string_literal: true

module WorkloadPaths
  class Path3326
    INDEX = 3326
    MODEL_OFFSETS = [125, 72, 71, 79, 107, 194, 130, 185].freeze
    SALT = 15028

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
