# frozen_string_literal: true

module WorkloadPaths
  class Path2820
    INDEX = 2820
    MODEL_OFFSETS = [32, 125, 25, 90, 28, 99, 129, 20, 120, 167, 19, 1].freeze
    SALT = 64592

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
