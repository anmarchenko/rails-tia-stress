# frozen_string_literal: true

module WorkloadPaths
  class Path3607
    INDEX = 3607
    MODEL_OFFSETS = [134, 80, 37, 183, 132, 189, 54, 6].freeze
    SALT = 76228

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
