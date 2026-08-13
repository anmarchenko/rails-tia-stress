# frozen_string_literal: true

module WorkloadPaths
  class Path3542
    INDEX = 3542
    MODEL_OFFSETS = [68, 31, 58, 141, 16, 140, 183, 174, 155, 106].freeze
    SALT = 34966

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
