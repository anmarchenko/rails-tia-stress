# frozen_string_literal: true

module WorkloadPaths
  class Path5629
    INDEX = 5629
    MODEL_OFFSETS = [113, 171, 28, 195, 74, 18, 129, 66, 14, 95].freeze
    SALT = 73192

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
