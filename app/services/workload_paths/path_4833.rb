# frozen_string_literal: true

module WorkloadPaths
  class Path4833
    INDEX = 4833
    MODEL_OFFSETS = [156, 55, 29, 163, 98, 32, 74, 57, 50, 180, 165, 140].freeze
    SALT = 41490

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
