# frozen_string_literal: true

module WorkloadPaths
  class Path1408
    INDEX = 1408
    MODEL_OFFSETS = [167, 69, 112, 46, 7, 199, 159, 151, 133, 61, 135, 6].freeze
    SALT = 54186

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
