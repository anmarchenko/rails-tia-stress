# frozen_string_literal: true

module WorkloadPaths
  class Path2100
    INDEX = 2100
    MODEL_OFFSETS = [118, 191, 53, 143, 99, 27, 12, 5, 41, 74, 83, 144].freeze
    SALT = 17955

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
