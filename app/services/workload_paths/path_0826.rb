# frozen_string_literal: true

module WorkloadPaths
  class Path0826
    INDEX = 826
    MODEL_OFFSETS = [1, 137, 28, 60, 25].freeze
    SALT = 88422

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
