# frozen_string_literal: true

module WorkloadPaths
  class Path0413
    INDEX = 413
    MODEL_OFFSETS = [146, 12, 84, 3, 195, 43, 61, 133, 109, 11, 104].freeze
    SALT = 16316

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
