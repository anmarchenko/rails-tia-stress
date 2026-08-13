# frozen_string_literal: true

module WorkloadPaths
  class Path4348
    INDEX = 4348
    MODEL_OFFSETS = [55, 128, 172, 188, 56, 14, 147, 189].freeze
    SALT = 16261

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
