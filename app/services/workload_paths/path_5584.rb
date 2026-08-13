# frozen_string_literal: true

module WorkloadPaths
  class Path5584
    INDEX = 5584
    MODEL_OFFSETS = [193, 59, 84, 130, 28, 158, 124, 183, 199, 38, 96].freeze
    SALT = 82921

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
