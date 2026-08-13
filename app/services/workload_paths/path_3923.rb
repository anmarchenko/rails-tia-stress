# frozen_string_literal: true

module WorkloadPaths
  class Path3923
    INDEX = 3923
    MODEL_OFFSETS = [122, 117, 10, 194, 192, 3, 108, 57, 120, 18].freeze
    SALT = 79672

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
