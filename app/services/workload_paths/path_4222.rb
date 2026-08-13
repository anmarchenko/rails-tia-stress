# frozen_string_literal: true

module WorkloadPaths
  class Path4222
    INDEX = 4222
    MODEL_OFFSETS = [124, 142, 27, 21, 61, 85, 46, 175, 75, 107, 189].freeze
    SALT = 51541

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
