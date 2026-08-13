# frozen_string_literal: true

module WorkloadPaths
  class Path1758
    INDEX = 1758
    MODEL_OFFSETS = [184, 104, 157, 173, 0, 155, 191, 112, 54, 4].freeze
    SALT = 92364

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
