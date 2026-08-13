# frozen_string_literal: true

module WorkloadPaths
  class Path1512
    INDEX = 1512
    MODEL_OFFSETS = [156, 163, 113, 36, 12, 111, 161, 124, 116].freeze
    SALT = 69607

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
