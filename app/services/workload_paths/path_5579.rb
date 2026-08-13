# frozen_string_literal: true

module WorkloadPaths
  class Path5579
    INDEX = 5579
    MODEL_OFFSETS = [112, 199, 121, 182, 29, 127, 124, 47, 184, 185, 178].freeze
    SALT = 79725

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
