# frozen_string_literal: true

module WorkloadPaths
  class Path1056
    INDEX = 1056
    MODEL_OFFSETS = [51, 70, 175, 55, 9, 29, 17, 60].freeze
    SALT = 14749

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
