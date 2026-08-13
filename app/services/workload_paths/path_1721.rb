# frozen_string_literal: true

module WorkloadPaths
  class Path1721
    INDEX = 1721
    MODEL_OFFSETS = [49, 111, 18, 90, 168, 26, 120, 113, 183, 38].freeze
    SALT = 11583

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
