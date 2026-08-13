# frozen_string_literal: true

module WorkloadPaths
  class Path2008
    INDEX = 2008
    MODEL_OFFSETS = [7, 115, 57, 8, 10, 196, 183, 150, 112].freeze
    SALT = 42199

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
