# frozen_string_literal: true

module WorkloadPaths
  class Path1918
    INDEX = 1918
    MODEL_OFFSETS = [104, 94, 161, 179, 147, 117, 184].freeze
    SALT = 86091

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
