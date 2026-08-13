# frozen_string_literal: true

module WorkloadPaths
  class Path3440
    INDEX = 3440
    MODEL_OFFSETS = [160, 39, 126, 190, 115, 148, 166].freeze
    SALT = 53081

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
