# frozen_string_literal: true

module WorkloadPaths
  class Path3261
    INDEX = 3261
    MODEL_OFFSETS = [84, 141, 74, 167, 8, 60, 78, 173, 112, 68].freeze
    SALT = 25884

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
