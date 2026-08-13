# frozen_string_literal: true

module WorkloadPaths
  class Path1860
    INDEX = 1860
    MODEL_OFFSETS = [59, 170, 10, 100, 83, 163, 144, 51, 29, 151, 66].freeze
    SALT = 92251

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
