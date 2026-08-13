# frozen_string_literal: true

module WorkloadPaths
  class Path3989
    INDEX = 3989
    MODEL_OFFSETS = [180, 7, 83, 115, 188, 47, 23, 91, 35, 68, 79].freeze
    SALT = 53868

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
