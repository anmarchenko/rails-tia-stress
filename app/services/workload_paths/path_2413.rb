# frozen_string_literal: true

module WorkloadPaths
  class Path2413
    INDEX = 2413
    MODEL_OFFSETS = [88, 2, 196, 187, 61, 12, 139, 130, 27].freeze
    SALT = 76289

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
