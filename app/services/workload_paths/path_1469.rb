# frozen_string_literal: true

module WorkloadPaths
  class Path1469
    INDEX = 1469
    MODEL_OFFSETS = [194, 2, 0, 123, 55, 68, 130, 47].freeze
    SALT = 24617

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
