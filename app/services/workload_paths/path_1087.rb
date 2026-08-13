# frozen_string_literal: true

module WorkloadPaths
  class Path1087
    INDEX = 1087
    MODEL_OFFSETS = [67, 86, 34, 60, 194, 183, 117, 32, 82].freeze
    SALT = 96068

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
