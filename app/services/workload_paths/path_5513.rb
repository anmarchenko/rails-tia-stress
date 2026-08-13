# frozen_string_literal: true

module WorkloadPaths
  class Path5513
    INDEX = 5513
    MODEL_OFFSETS = [2, 162, 18, 54, 112, 60, 8, 16, 74, 147, 179, 163].freeze
    SALT = 95510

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
