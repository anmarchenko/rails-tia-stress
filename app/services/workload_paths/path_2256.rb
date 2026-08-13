# frozen_string_literal: true

module WorkloadPaths
  class Path2256
    INDEX = 2256
    MODEL_OFFSETS = [119, 24, 169, 195, 89, 85, 193, 55].freeze
    SALT = 51863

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
