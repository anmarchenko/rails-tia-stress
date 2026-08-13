# frozen_string_literal: true

module WorkloadPaths
  class Path2854
    INDEX = 2854
    MODEL_OFFSETS = [118, 114, 134, 26, 53, 82, 150].freeze
    SALT = 42289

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
