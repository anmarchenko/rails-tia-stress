# frozen_string_literal: true

module WorkloadPaths
  class Path2314
    INDEX = 2314
    MODEL_OFFSETS = [113, 19, 182, 45, 27].freeze
    SALT = 12333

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
