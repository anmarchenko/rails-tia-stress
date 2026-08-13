# frozen_string_literal: true

module WorkloadPaths
  class Path0514
    INDEX = 514
    MODEL_OFFSETS = [41, 115, 137, 194, 26, 113, 149].freeze
    SALT = 35833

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
