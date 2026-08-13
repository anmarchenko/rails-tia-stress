# frozen_string_literal: true

module WorkloadPaths
  class Path1730
    INDEX = 1730
    MODEL_OFFSETS = [194, 120, 66, 167, 129, 29, 25, 8].freeze
    SALT = 21263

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
