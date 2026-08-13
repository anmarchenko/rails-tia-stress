# frozen_string_literal: true

module WorkloadPaths
  class Path3268
    INDEX = 3268
    MODEL_OFFSETS = [71, 67, 1, 37, 8, 134, 78, 39, 87, 54, 13].freeze
    SALT = 15456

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
