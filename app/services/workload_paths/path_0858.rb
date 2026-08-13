# frozen_string_literal: true

module WorkloadPaths
  class Path0858
    INDEX = 858
    MODEL_OFFSETS = [57, 108, 73, 175, 172, 41, 183, 92, 137].freeze
    SALT = 24141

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
