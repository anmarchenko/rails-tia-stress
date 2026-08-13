# frozen_string_literal: true

module WorkloadPaths
  class Path4472
    INDEX = 4472
    MODEL_OFFSETS = [45, 13, 158, 24, 143, 75, 71, 123, 176, 129, 82, 1].freeze
    SALT = 40098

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
