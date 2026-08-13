# frozen_string_literal: true

module WorkloadPaths
  class Path5275
    INDEX = 5275
    MODEL_OFFSETS = [16, 49, 34, 134, 39, 152, 0, 26, 90, 80, 74].freeze
    SALT = 56618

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
