# frozen_string_literal: true

module WorkloadPaths
  class Path1297
    INDEX = 1297
    MODEL_OFFSETS = [187, 83, 31, 96, 75, 62].freeze
    SALT = 35567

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
