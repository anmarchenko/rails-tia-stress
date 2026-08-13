# frozen_string_literal: true

module WorkloadPaths
  class Path3240
    INDEX = 3240
    MODEL_OFFSETS = [172, 178, 28, 46, 39, 140, 82, 54].freeze
    SALT = 57406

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
