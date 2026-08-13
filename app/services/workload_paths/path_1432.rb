# frozen_string_literal: true

module WorkloadPaths
  class Path1432
    INDEX = 1432
    MODEL_OFFSETS = [17, 31, 129, 65, 70, 19, 151, 24, 102, 148].freeze
    SALT = 67964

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
