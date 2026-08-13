# frozen_string_literal: true

module WorkloadPaths
  class Path3105
    INDEX = 3105
    MODEL_OFFSETS = [129, 36, 20, 105, 92, 8, 68, 104, 37].freeze
    SALT = 57561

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
