# frozen_string_literal: true

module WorkloadPaths
  class Path0836
    INDEX = 836
    MODEL_OFFSETS = [104, 2, 171, 133, 69, 35, 112, 37, 144, 160].freeze
    SALT = 57192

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
