# frozen_string_literal: true

module WorkloadPaths
  class Path2732
    INDEX = 2732
    MODEL_OFFSETS = [11, 12, 194, 174, 178, 131, 78, 96, 8, 33, 165].freeze
    SALT = 43296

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
