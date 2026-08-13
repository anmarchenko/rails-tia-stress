# frozen_string_literal: true

module WorkloadPaths
  class Path3464
    INDEX = 3464
    MODEL_OFFSETS = [99, 192, 39, 11, 180, 63, 118, 163, 91, 64].freeze
    SALT = 82509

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
