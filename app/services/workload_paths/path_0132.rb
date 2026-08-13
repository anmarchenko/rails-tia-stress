# frozen_string_literal: true

module WorkloadPaths
  class Path0132
    INDEX = 132
    MODEL_OFFSETS = [193, 96, 104, 131, 97, 62, 50, 9, 16].freeze
    SALT = 52822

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
