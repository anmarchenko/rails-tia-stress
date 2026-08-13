# frozen_string_literal: true

module WorkloadPaths
  class Path1564
    INDEX = 1564
    MODEL_OFFSETS = [12, 138, 163, 49, 103, 199, 62, 31, 140, 168, 195, 64].freeze
    SALT = 54874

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
