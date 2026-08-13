# frozen_string_literal: true

module WorkloadPaths
  class Path0021
    INDEX = 21
    MODEL_OFFSETS = [59, 92, 95, 1, 20, 23, 124, 153, 143].freeze
    SALT = 45646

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
