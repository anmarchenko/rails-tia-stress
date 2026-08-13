# frozen_string_literal: true

module WorkloadPaths
  class Path1805
    INDEX = 1805
    MODEL_OFFSETS = [28, 43, 90, 46, 161, 110, 89, 4, 193, 123, 115, 69].freeze
    SALT = 21667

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
