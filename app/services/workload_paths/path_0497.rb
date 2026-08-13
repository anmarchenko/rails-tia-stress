# frozen_string_literal: true

module WorkloadPaths
  class Path0497
    INDEX = 497
    MODEL_OFFSETS = [99, 102, 135, 69, 24, 175, 43, 6, 178, 54, 96, 77].freeze
    SALT = 35851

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
