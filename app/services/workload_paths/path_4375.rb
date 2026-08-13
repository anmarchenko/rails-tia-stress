# frozen_string_literal: true

module WorkloadPaths
  class Path4375
    INDEX = 4375
    MODEL_OFFSETS = [176, 49, 135, 48, 174, 160, 197, 62, 81, 113].freeze
    SALT = 22751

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
