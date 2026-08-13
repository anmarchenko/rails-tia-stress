# frozen_string_literal: true

module WorkloadPaths
  class Path3172
    INDEX = 3172
    MODEL_OFFSETS = [23, 189, 171, 150, 81, 155, 73].freeze
    SALT = 82393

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
