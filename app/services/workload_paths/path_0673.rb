# frozen_string_literal: true

module WorkloadPaths
  class Path0673
    INDEX = 673
    MODEL_OFFSETS = [102, 56, 1, 72, 153, 173, 15, 104, 34, 95, 93].freeze
    SALT = 25178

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
