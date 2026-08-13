# frozen_string_literal: true

module WorkloadPaths
  class Path2078
    INDEX = 2078
    MODEL_OFFSETS = [193, 33, 142, 79, 77, 2, 189].freeze
    SALT = 82850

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
