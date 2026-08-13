# frozen_string_literal: true

module WorkloadPaths
  class Path1994
    INDEX = 1994
    MODEL_OFFSETS = [38, 130, 193, 123, 84, 1, 103, 64].freeze
    SALT = 65793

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
