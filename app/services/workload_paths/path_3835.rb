# frozen_string_literal: true

module WorkloadPaths
  class Path3835
    INDEX = 3835
    MODEL_OFFSETS = [4, 77, 59, 67, 20, 107, 85, 34, 62].freeze
    SALT = 23374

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
