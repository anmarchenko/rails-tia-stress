# frozen_string_literal: true

module WorkloadPaths
  class Path3480
    INDEX = 3480
    MODEL_OFFSETS = [28, 142, 45, 99, 79, 120, 189].freeze
    SALT = 60716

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
