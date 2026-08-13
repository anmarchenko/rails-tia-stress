# frozen_string_literal: true

module WorkloadPaths
  class Path1976
    INDEX = 1976
    MODEL_OFFSETS = [175, 22, 59, 92, 165, 24, 86, 118, 0, 145].freeze
    SALT = 77327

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
