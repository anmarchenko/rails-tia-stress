# frozen_string_literal: true

module WorkloadPaths
  class Path0478
    INDEX = 478
    MODEL_OFFSETS = [88, 179, 73, 28, 12, 132, 71, 77, 138, 2, 31].freeze
    SALT = 15662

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
