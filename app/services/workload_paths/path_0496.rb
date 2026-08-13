# frozen_string_literal: true

module WorkloadPaths
  class Path0496
    INDEX = 496
    MODEL_OFFSETS = [55, 182, 165, 146, 141, 176, 33, 123, 95, 32, 15, 78].freeze
    SALT = 18064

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
