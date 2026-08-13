# frozen_string_literal: true

module WorkloadPaths
  class Path2240
    INDEX = 2240
    MODEL_OFFSETS = [7, 105, 110, 103, 114, 32, 56, 52, 175, 0, 37, 39].freeze
    SALT = 62003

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
