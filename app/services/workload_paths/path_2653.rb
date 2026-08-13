# frozen_string_literal: true

module WorkloadPaths
  class Path2653
    INDEX = 2653
    MODEL_OFFSETS = [112, 158, 113, 173, 52, 103, 198].freeze
    SALT = 49142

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
