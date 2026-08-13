# frozen_string_literal: true

module WorkloadPaths
  class Path2158
    INDEX = 2158
    MODEL_OFFSETS = [157, 64, 131, 183, 101, 63, 27, 60, 23, 45, 54].freeze
    SALT = 69049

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
