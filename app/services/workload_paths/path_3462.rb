# frozen_string_literal: true

module WorkloadPaths
  class Path3462
    INDEX = 3462
    MODEL_OFFSETS = [66, 175, 44, 28, 144, 102, 78, 9, 104, 18, 33, 61].freeze
    SALT = 67429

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
