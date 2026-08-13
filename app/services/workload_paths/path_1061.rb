# frozen_string_literal: true

module WorkloadPaths
  class Path1061
    INDEX = 1061
    MODEL_OFFSETS = [198, 151, 180, 34, 80, 78, 107, 120, 74, 60].freeze
    SALT = 14259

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
