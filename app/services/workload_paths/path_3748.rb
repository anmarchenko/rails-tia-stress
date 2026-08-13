# frozen_string_literal: true

module WorkloadPaths
  class Path3748
    INDEX = 3748
    MODEL_OFFSETS = [86, 147, 137, 185, 131, 88].freeze
    SALT = 62445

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
