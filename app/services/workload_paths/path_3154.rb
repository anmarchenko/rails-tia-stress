# frozen_string_literal: true

module WorkloadPaths
  class Path3154
    INDEX = 3154
    MODEL_OFFSETS = [52, 85, 171, 127, 179, 129, 153, 31, 119, 16, 124, 107].freeze
    SALT = 71944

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
