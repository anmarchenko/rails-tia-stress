# frozen_string_literal: true

module WorkloadPaths
  class Path3012
    INDEX = 3012
    MODEL_OFFSETS = [23, 0, 50, 131, 175, 13, 148, 163, 146, 182, 11].freeze
    SALT = 34483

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
