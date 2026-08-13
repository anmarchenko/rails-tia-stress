# frozen_string_literal: true

module WorkloadPaths
  class Path3414
    INDEX = 3414
    MODEL_OFFSETS = [181, 138, 78, 151, 13, 48, 175, 64, 90].freeze
    SALT = 67777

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
