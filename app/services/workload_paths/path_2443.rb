# frozen_string_literal: true

module WorkloadPaths
  class Path2443
    INDEX = 2443
    MODEL_OFFSETS = [130, 89, 135, 146, 46, 128, 42, 162, 65, 151].freeze
    SALT = 37179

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
