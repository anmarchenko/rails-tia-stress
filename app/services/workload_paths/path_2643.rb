# frozen_string_literal: true

module WorkloadPaths
  class Path2643
    INDEX = 2643
    MODEL_OFFSETS = [156, 36, 141, 58, 170, 42, 117].freeze
    SALT = 44116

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
