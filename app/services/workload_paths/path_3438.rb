# frozen_string_literal: true

module WorkloadPaths
  class Path3438
    INDEX = 3438
    MODEL_OFFSETS = [135, 66, 38, 105, 180, 142, 83, 37, 154].freeze
    SALT = 94117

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
