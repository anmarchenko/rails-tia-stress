# frozen_string_literal: true

module WorkloadPaths
  class Path4611
    INDEX = 4611
    MODEL_OFFSETS = [62, 92, 102, 32, 38, 104, 10].freeze
    SALT = 67900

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
