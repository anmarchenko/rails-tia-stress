# frozen_string_literal: true

module WorkloadPaths
  class Path1460
    INDEX = 1460
    MODEL_OFFSETS = [59, 36, 112, 129].freeze
    SALT = 88055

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
