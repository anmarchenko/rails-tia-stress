# frozen_string_literal: true

module WorkloadPaths
  class Path3180
    INDEX = 3180
    MODEL_OFFSETS = [113, 169, 39, 52, 179, 125, 41, 85, 43, 140].freeze
    SALT = 63104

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
