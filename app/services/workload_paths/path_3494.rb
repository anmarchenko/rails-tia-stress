# frozen_string_literal: true

module WorkloadPaths
  class Path3494
    INDEX = 3494
    MODEL_OFFSETS = [4, 7, 25, 160, 129, 189, 90, 37, 12, 93, 116].freeze
    SALT = 34926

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
