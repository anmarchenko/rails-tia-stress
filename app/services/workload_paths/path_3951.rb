# frozen_string_literal: true

module WorkloadPaths
  class Path3951
    INDEX = 3951
    MODEL_OFFSETS = [108, 150, 100, 176, 175, 50, 113].freeze
    SALT = 29613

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
