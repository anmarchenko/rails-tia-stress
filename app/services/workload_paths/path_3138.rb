# frozen_string_literal: true

module WorkloadPaths
  class Path3138
    INDEX = 3138
    MODEL_OFFSETS = [1, 194, 96, 137, 79, 87, 131, 184, 62].freeze
    SALT = 44386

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
