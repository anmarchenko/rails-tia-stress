# frozen_string_literal: true

module WorkloadPaths
  class Path0667
    INDEX = 667
    MODEL_OFFSETS = [52, 66, 58, 42, 198].freeze
    SALT = 98944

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
