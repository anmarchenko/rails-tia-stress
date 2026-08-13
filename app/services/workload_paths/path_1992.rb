# frozen_string_literal: true

module WorkloadPaths
  class Path1992
    INDEX = 1992
    MODEL_OFFSETS = [187, 140, 191, 91, 174, 196, 63, 30].freeze
    SALT = 65690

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
