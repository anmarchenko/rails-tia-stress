# frozen_string_literal: true

module WorkloadPaths
  class Path3397
    INDEX = 3397
    MODEL_OFFSETS = [26, 21, 75, 50, 196, 92, 124].freeze
    SALT = 74351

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
