# frozen_string_literal: true

module WorkloadPaths
  class Path2476
    INDEX = 2476
    MODEL_OFFSETS = [4, 75, 176, 91, 49, 117, 130, 140, 151].freeze
    SALT = 28775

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
