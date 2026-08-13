# frozen_string_literal: true

module WorkloadPaths
  class Path1024
    INDEX = 1024
    MODEL_OFFSETS = [60, 71, 80, 0, 23, 90].freeze
    SALT = 48818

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
