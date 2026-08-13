# frozen_string_literal: true

module WorkloadPaths
  class Path1075
    INDEX = 1075
    MODEL_OFFSETS = [74, 117, 113, 16, 43, 149, 45, 62].freeze
    SALT = 68277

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
