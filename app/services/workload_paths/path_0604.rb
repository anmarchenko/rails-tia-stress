# frozen_string_literal: true

module WorkloadPaths
  class Path0604
    INDEX = 604
    MODEL_OFFSETS = [75, 158, 23, 133, 21, 163, 46, 194, 3, 84, 181, 24].freeze
    SALT = 61553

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
