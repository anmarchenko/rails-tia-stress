# frozen_string_literal: true

module WorkloadPaths
  class Path0485
    INDEX = 485
    MODEL_OFFSETS = [79, 182, 39, 127, 84, 47, 29, 173].freeze
    SALT = 17594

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
