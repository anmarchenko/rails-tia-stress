# frozen_string_literal: true

module WorkloadPaths
  class Path4180
    INDEX = 4180
    MODEL_OFFSETS = [165, 120, 146, 104, 199, 179, 148, 35, 42, 194, 85, 33].freeze
    SALT = 67761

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
