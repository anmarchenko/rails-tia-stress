# frozen_string_literal: true

module WorkloadPaths
  class Path3427
    INDEX = 3427
    MODEL_OFFSETS = [26, 85, 63, 57, 11, 33, 96, 59, 198, 89].freeze
    SALT = 85217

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
