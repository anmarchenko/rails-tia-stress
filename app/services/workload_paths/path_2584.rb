# frozen_string_literal: true

module WorkloadPaths
  class Path2584
    INDEX = 2584
    MODEL_OFFSETS = [139, 79, 18, 12, 69, 62, 195, 181, 183, 134].freeze
    SALT = 24371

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
