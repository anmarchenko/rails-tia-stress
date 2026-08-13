# frozen_string_literal: true

module WorkloadPaths
  class Path0237
    INDEX = 237
    MODEL_OFFSETS = [89, 23, 30, 177, 149, 36, 99, 1, 94].freeze
    SALT = 48429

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
