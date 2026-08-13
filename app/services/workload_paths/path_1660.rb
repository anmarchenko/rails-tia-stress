# frozen_string_literal: true

module WorkloadPaths
  class Path1660
    INDEX = 1660
    MODEL_OFFSETS = [48, 7, 53, 0, 168, 59, 152, 93].freeze
    SALT = 64790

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
