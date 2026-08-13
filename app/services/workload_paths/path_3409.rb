# frozen_string_literal: true

module WorkloadPaths
  class Path3409
    INDEX = 3409
    MODEL_OFFSETS = [191, 125, 132, 92, 167, 59, 76, 105, 8, 168, 156, 47].freeze
    SALT = 85549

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
