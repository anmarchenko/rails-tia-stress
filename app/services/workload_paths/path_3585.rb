# frozen_string_literal: true

module WorkloadPaths
  class Path3585
    INDEX = 3585
    MODEL_OFFSETS = [180, 57, 100, 184, 134, 155, 120].freeze
    SALT = 32544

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
