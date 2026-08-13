# frozen_string_literal: true

module WorkloadPaths
  class Path4538
    INDEX = 4538
    MODEL_OFFSETS = [137, 178, 38, 61, 50, 22, 180, 150].freeze
    SALT = 42138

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
