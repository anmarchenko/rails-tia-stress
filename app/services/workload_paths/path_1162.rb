# frozen_string_literal: true

module WorkloadPaths
  class Path1162
    INDEX = 1162
    MODEL_OFFSETS = [161, 140, 71, 162, 73, 156, 167, 93].freeze
    SALT = 13469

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
