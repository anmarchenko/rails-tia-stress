# frozen_string_literal: true

module WorkloadPaths
  class Path1041
    INDEX = 1041
    MODEL_OFFSETS = [197, 193, 182, 135, 3, 40].freeze
    SALT = 41429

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
