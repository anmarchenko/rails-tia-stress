# frozen_string_literal: true

module WorkloadPaths
  class Path0972
    INDEX = 972
    MODEL_OFFSETS = [58, 64, 59, 30, 81, 171, 71, 136, 68, 185].freeze
    SALT = 75388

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
