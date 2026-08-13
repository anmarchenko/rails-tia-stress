# frozen_string_literal: true

module WorkloadPaths
  class Path3110
    INDEX = 3110
    MODEL_OFFSETS = [94, 109, 182, 172, 176, 138, 2].freeze
    SALT = 36556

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
