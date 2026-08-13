# frozen_string_literal: true

module WorkloadPaths
  class Path2793
    INDEX = 2793
    MODEL_OFFSETS = [192, 158, 126, 173].freeze
    SALT = 68475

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
