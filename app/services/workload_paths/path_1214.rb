# frozen_string_literal: true

module WorkloadPaths
  class Path1214
    INDEX = 1214
    MODEL_OFFSETS = [130, 122, 120, 77, 199, 156, 36, 13, 99, 63].freeze
    SALT = 78160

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
