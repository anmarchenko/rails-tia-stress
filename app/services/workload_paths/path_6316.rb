# frozen_string_literal: true

module WorkloadPaths
  class Path6316
    INDEX = 6316
    MODEL_OFFSETS = [78, 147, 115, 95, 125, 118, 80].freeze
    SALT = 69512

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
