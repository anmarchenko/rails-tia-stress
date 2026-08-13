# frozen_string_literal: true

module WorkloadPaths
  class Path4519
    INDEX = 4519
    MODEL_OFFSETS = [6, 145, 84, 61, 24, 28, 50, 167, 86, 189, 118].freeze
    SALT = 64577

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
