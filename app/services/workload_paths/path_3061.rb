# frozen_string_literal: true

module WorkloadPaths
  class Path3061
    INDEX = 3061
    MODEL_OFFSETS = [60, 191, 10, 144, 91, 120, 15, 147, 193].freeze
    SALT = 87944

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
