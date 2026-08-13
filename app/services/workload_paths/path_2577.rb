# frozen_string_literal: true

module WorkloadPaths
  class Path2577
    INDEX = 2577
    MODEL_OFFSETS = [36, 153, 176, 150].freeze
    SALT = 90574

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
