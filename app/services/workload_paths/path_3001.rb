# frozen_string_literal: true

module WorkloadPaths
  class Path3001
    INDEX = 3001
    MODEL_OFFSETS = [13, 59, 120, 73, 188, 6, 122, 0, 74].freeze
    SALT = 93574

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
