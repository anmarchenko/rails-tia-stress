# frozen_string_literal: true

module WorkloadPaths
  class Path1666
    INDEX = 1666
    MODEL_OFFSETS = [130, 28, 132, 88, 164, 167, 8, 65, 11, 76].freeze
    SALT = 60556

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
