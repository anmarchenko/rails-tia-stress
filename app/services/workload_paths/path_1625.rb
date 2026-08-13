# frozen_string_literal: true

module WorkloadPaths
  class Path1625
    INDEX = 1625
    MODEL_OFFSETS = [167, 173, 24, 183, 172, 185].freeze
    SALT = 75599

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
