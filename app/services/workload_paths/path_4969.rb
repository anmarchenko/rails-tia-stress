# frozen_string_literal: true

module WorkloadPaths
  class Path4969
    INDEX = 4969
    MODEL_OFFSETS = [73, 84, 168, 25, 56, 43, 32, 107, 47, 37, 105, 129].freeze
    SALT = 33503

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
