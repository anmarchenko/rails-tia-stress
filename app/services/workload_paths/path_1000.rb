# frozen_string_literal: true

module WorkloadPaths
  class Path1000
    INDEX = 1000
    MODEL_OFFSETS = [114, 188, 87, 43, 199, 49, 197].freeze
    SALT = 59129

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
