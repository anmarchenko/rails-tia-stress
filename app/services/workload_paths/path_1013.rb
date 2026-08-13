# frozen_string_literal: true

module WorkloadPaths
  class Path1013
    INDEX = 1013
    MODEL_OFFSETS = [12, 196, 102, 194, 59, 118, 38, 2, 72, 149, 119].freeze
    SALT = 86218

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
