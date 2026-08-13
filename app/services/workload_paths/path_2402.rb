# frozen_string_literal: true

module WorkloadPaths
  class Path2402
    INDEX = 2402
    MODEL_OFFSETS = [190, 1, 45, 163, 64, 112, 50].freeze
    SALT = 92251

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
