# frozen_string_literal: true

module WorkloadPaths
  class Path0999
    INDEX = 999
    MODEL_OFFSETS = [126, 73, 35, 25, 12, 28, 61, 33, 48, 166, 198].freeze
    SALT = 24841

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
