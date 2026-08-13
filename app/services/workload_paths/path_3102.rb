# frozen_string_literal: true

module WorkloadPaths
  class Path3102
    INDEX = 3102
    MODEL_OFFSETS = [143, 101, 89, 155, 60, 58, 92, 68, 63].freeze
    SALT = 58355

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
