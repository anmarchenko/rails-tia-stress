# frozen_string_literal: true

module WorkloadPaths
  class Path0143
    INDEX = 143
    MODEL_OFFSETS = [197, 154, 19, 142, 52, 66, 64, 130, 63, 10, 134, 60].freeze
    SALT = 87584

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
