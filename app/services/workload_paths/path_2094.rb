# frozen_string_literal: true

module WorkloadPaths
  class Path2094
    INDEX = 2094
    MODEL_OFFSETS = [49, 87, 111, 85, 98, 92, 76, 126, 166, 73, 10, 93].freeze
    SALT = 55597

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
