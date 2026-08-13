# frozen_string_literal: true

module WorkloadPaths
  class Path2839
    INDEX = 2839
    MODEL_OFFSETS = [147, 0, 12, 66, 155, 10, 38, 99].freeze
    SALT = 65773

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
