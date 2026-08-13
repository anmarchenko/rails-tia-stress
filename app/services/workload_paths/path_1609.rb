# frozen_string_literal: true

module WorkloadPaths
  class Path1609
    INDEX = 1609
    MODEL_OFFSETS = [162, 8, 175, 158, 85].freeze
    SALT = 48140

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
