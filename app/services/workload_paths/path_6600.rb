# frozen_string_literal: true

module WorkloadPaths
  class Path6600
    INDEX = 6600
    MODEL_OFFSETS = [86, 199, 123, 44, 127, 168, 42].freeze
    SALT = 95398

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
