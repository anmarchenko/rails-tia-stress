# frozen_string_literal: true

module WorkloadPaths
  class Path3706
    INDEX = 3706
    MODEL_OFFSETS = [0, 90, 68, 59, 105, 29, 124, 121, 137, 28, 4, 99].freeze
    SALT = 90299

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
