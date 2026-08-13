# frozen_string_literal: true

module WorkloadPaths
  class Path0197
    INDEX = 197
    MODEL_OFFSETS = [64, 71, 193, 31, 66, 161, 188, 196].freeze
    SALT = 39959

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
