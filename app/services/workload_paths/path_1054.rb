# frozen_string_literal: true

module WorkloadPaths
  class Path1054
    INDEX = 1054
    MODEL_OFFSETS = [194, 76, 48, 81, 19, 105, 53, 152, 75, 168].freeze
    SALT = 77039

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
