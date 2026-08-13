# frozen_string_literal: true

module WorkloadPaths
  class Path3548
    INDEX = 3548
    MODEL_OFFSETS = [194, 147, 134, 97, 149, 116, 64, 178, 125].freeze
    SALT = 67825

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
