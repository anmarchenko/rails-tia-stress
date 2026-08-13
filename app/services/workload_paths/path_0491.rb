# frozen_string_literal: true

module WorkloadPaths
  class Path0491
    INDEX = 491
    MODEL_OFFSETS = [196, 90, 16, 50, 190, 175, 181, 86, 124, 127].freeze
    SALT = 62897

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
