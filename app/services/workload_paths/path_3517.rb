# frozen_string_literal: true

module WorkloadPaths
  class Path3517
    INDEX = 3517
    MODEL_OFFSETS = [164, 93, 116, 68, 31].freeze
    SALT = 57482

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
