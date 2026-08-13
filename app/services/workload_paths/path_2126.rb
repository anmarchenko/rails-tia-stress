# frozen_string_literal: true

module WorkloadPaths
  class Path2126
    INDEX = 2126
    MODEL_OFFSETS = [91, 103, 12, 18, 125, 148, 187].freeze
    SALT = 52539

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
