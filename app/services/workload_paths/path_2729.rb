# frozen_string_literal: true

module WorkloadPaths
  class Path2729
    INDEX = 2729
    MODEL_OFFSETS = [148, 78, 128, 124, 35, 137, 109, 178, 76].freeze
    SALT = 87466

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
