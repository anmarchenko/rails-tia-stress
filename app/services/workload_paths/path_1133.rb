# frozen_string_literal: true

module WorkloadPaths
  class Path1133
    INDEX = 1133
    MODEL_OFFSETS = [132, 18, 92, 118, 85].freeze
    SALT = 91525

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
