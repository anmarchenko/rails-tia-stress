# frozen_string_literal: true

module WorkloadPaths
  class Path1461
    INDEX = 1461
    MODEL_OFFSETS = [181, 60, 121, 137, 11, 31, 128].freeze
    SALT = 91535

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
