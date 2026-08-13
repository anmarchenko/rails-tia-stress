# frozen_string_literal: true

module WorkloadPaths
  class Path5470
    INDEX = 5470
    MODEL_OFFSETS = [103, 69, 30, 95, 196, 140, 121, 147, 23, 78].freeze
    SALT = 46292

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
