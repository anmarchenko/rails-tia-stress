# frozen_string_literal: true

module WorkloadPaths
  class Path1369
    INDEX = 1369
    MODEL_OFFSETS = [135, 10, 86, 168, 0, 148, 167, 137, 134].freeze
    SALT = 65128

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
