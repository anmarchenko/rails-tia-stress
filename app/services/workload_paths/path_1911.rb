# frozen_string_literal: true

module WorkloadPaths
  class Path1911
    INDEX = 1911
    MODEL_OFFSETS = [88, 83, 93, 113, 125, 110, 184, 15].freeze
    SALT = 78135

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
