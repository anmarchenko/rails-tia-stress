# frozen_string_literal: true

module WorkloadPaths
  class Path3538
    INDEX = 3538
    MODEL_OFFSETS = [24, 124, 134, 19, 128, 106, 62, 188, 126, 18, 137].freeze
    SALT = 68995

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
