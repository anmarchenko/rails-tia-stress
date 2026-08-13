# frozen_string_literal: true

module WorkloadPaths
  class Path4361
    INDEX = 4361
    MODEL_OFFSETS = [51, 197, 82, 20, 73, 8, 153, 76, 89, 196, 71, 160].freeze
    SALT = 75923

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
