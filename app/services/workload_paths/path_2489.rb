# frozen_string_literal: true

module WorkloadPaths
  class Path2489
    INDEX = 2489
    MODEL_OFFSETS = [100, 162, 132, 149, 85, 134, 30, 67, 124, 1, 88, 161].freeze
    SALT = 70031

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
