# frozen_string_literal: true

module WorkloadPaths
  class Path1139
    INDEX = 1139
    MODEL_OFFSETS = [64, 137, 136, 138].freeze
    SALT = 41159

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
