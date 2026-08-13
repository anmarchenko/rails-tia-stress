# frozen_string_literal: true

module WorkloadPaths
  class Path3818
    INDEX = 3818
    MODEL_OFFSETS = [35, 23, 54, 111, 17, 22, 140, 171, 59, 86].freeze
    SALT = 66935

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
