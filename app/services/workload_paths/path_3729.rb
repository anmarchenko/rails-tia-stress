# frozen_string_literal: true

module WorkloadPaths
  class Path3729
    INDEX = 3729
    MODEL_OFFSETS = [0, 169, 34, 3, 58, 126, 162, 128, 52, 140, 66, 94].freeze
    SALT = 80536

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
