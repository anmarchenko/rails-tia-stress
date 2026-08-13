# frozen_string_literal: true

module WorkloadPaths
  class Path2258
    INDEX = 2258
    MODEL_OFFSETS = [81, 100, 57, 118, 164, 175, 144, 38, 176].freeze
    SALT = 13715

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
