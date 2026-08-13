# frozen_string_literal: true

module WorkloadPaths
  class Path5625
    INDEX = 5625
    MODEL_OFFSETS = [180, 15, 46, 75, 40, 24, 6, 59, 66, 150, 177].freeze
    SALT = 30401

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
