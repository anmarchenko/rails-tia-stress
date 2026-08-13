# frozen_string_literal: true

module WorkloadPaths
  class Path1077
    INDEX = 1077
    MODEL_OFFSETS = [70, 74, 161, 96, 121, 76, 3].freeze
    SALT = 21758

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
