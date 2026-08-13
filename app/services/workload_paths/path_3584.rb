# frozen_string_literal: true

module WorkloadPaths
  class Path3584
    INDEX = 3584
    MODEL_OFFSETS = [149, 183, 172, 142, 56, 104, 113, 58, 180].freeze
    SALT = 53622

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
