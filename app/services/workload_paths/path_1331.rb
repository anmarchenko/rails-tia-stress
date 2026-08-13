# frozen_string_literal: true

module WorkloadPaths
  class Path1331
    INDEX = 1331
    MODEL_OFFSETS = [171, 130, 6, 164, 57, 183, 53, 117, 76, 144, 79].freeze
    SALT = 94229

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
