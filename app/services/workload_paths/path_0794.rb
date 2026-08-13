# frozen_string_literal: true

module WorkloadPaths
  class Path0794
    INDEX = 794
    MODEL_OFFSETS = [105, 141, 162, 193, 165, 90, 31, 135, 109, 0, 4].freeze
    SALT = 40013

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
