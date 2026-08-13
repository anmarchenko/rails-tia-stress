# frozen_string_literal: true

module WorkloadPaths
  class Path2101
    INDEX = 2101
    MODEL_OFFSETS = [99, 12, 8, 59, 109, 144, 181, 149, 100, 142].freeze
    SALT = 12369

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
