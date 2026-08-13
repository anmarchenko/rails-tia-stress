# frozen_string_literal: true

module WorkloadPaths
  class Path1441
    INDEX = 1441
    MODEL_OFFSETS = [33, 40, 13, 120, 69, 108, 64, 166].freeze
    SALT = 32184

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
