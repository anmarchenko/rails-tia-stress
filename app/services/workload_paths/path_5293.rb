# frozen_string_literal: true

module WorkloadPaths
  class Path5293
    INDEX = 5293
    MODEL_OFFSETS = [116, 73, 110, 34, 92, 108, 19, 194, 95, 132].freeze
    SALT = 68790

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
