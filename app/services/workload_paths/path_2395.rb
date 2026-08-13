# frozen_string_literal: true

module WorkloadPaths
  class Path2395
    INDEX = 2395
    MODEL_OFFSETS = [194, 133, 189, 161, 110, 43, 108, 131, 94, 180].freeze
    SALT = 63898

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
