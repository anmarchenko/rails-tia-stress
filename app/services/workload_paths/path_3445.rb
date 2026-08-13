# frozen_string_literal: true

module WorkloadPaths
  class Path3445
    INDEX = 3445
    MODEL_OFFSETS = [45, 10, 5, 197, 44, 189, 25, 98, 36, 23].freeze
    SALT = 92116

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
