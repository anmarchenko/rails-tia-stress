# frozen_string_literal: true

module WorkloadPaths
  class Path3661
    INDEX = 3661
    MODEL_OFFSETS = [115, 101, 19, 166, 161, 60, 149, 144, 191].freeze
    SALT = 66964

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
