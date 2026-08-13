# frozen_string_literal: true

module WorkloadPaths
  class Path5834
    INDEX = 5834
    MODEL_OFFSETS = [103, 31, 5, 184, 175, 33, 142, 79, 93].freeze
    SALT = 18063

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
