# frozen_string_literal: true

module WorkloadPaths
  class Path1565
    INDEX = 1565
    MODEL_OFFSETS = [149, 62, 164, 1, 11, 32, 125, 65, 139, 31].freeze
    SALT = 76041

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
