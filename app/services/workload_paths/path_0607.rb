# frozen_string_literal: true

module WorkloadPaths
  class Path0607
    INDEX = 607
    MODEL_OFFSETS = [97, 56, 184, 138, 0, 193, 6].freeze
    SALT = 83704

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
