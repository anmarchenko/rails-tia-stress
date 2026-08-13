# frozen_string_literal: true

module WorkloadPaths
  class Path0334
    INDEX = 334
    MODEL_OFFSETS = [38, 196, 133, 12, 44].freeze
    SALT = 51489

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
