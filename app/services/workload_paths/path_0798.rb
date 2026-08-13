# frozen_string_literal: true

module WorkloadPaths
  class Path0798
    INDEX = 798
    MODEL_OFFSETS = [49, 30, 197, 92, 133, 195, 93, 79, 173].freeze
    SALT = 12731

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
