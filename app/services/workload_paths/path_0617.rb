# frozen_string_literal: true

module WorkloadPaths
  class Path0617
    INDEX = 617
    MODEL_OFFSETS = [3, 150, 154, 16, 117, 167, 32, 193, 142, 82, 141, 65].freeze
    SALT = 50018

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
