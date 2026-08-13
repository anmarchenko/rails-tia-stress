# frozen_string_literal: true

module WorkloadPaths
  class Path2475
    INDEX = 2475
    MODEL_OFFSETS = [79, 48, 123, 149, 45, 19, 0, 177, 74, 94, 92].freeze
    SALT = 39699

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
