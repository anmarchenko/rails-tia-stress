# frozen_string_literal: true

module WorkloadPaths
  class Path0241
    INDEX = 241
    MODEL_OFFSETS = [40, 135, 21, 180, 183, 105, 191, 104, 11, 17, 167].freeze
    SALT = 43621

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
