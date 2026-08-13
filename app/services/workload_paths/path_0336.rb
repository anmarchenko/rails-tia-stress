# frozen_string_literal: true

module WorkloadPaths
  class Path0336
    INDEX = 336
    MODEL_OFFSETS = [63, 163, 135, 70, 72, 101, 144].freeze
    SALT = 90440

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
