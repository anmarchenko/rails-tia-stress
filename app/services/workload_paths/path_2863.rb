# frozen_string_literal: true

module WorkloadPaths
  class Path2863
    INDEX = 2863
    MODEL_OFFSETS = [105, 75, 62, 199, 72, 143, 183, 107, 42, 37, 36, 131].freeze
    SALT = 79768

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
