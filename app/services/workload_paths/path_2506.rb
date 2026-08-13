# frozen_string_literal: true

module WorkloadPaths
  class Path2506
    INDEX = 2506
    MODEL_OFFSETS = [188, 178, 101, 82, 72, 43, 134, 105, 57, 119].freeze
    SALT = 78604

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
