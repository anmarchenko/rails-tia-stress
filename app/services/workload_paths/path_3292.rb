# frozen_string_literal: true

module WorkloadPaths
  class Path3292
    INDEX = 3292
    MODEL_OFFSETS = [153, 91, 57, 12, 6, 5].freeze
    SALT = 51174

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
