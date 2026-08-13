# frozen_string_literal: true

module WorkloadPaths
  class Path5317
    INDEX = 5317
    MODEL_OFFSETS = [63, 194, 165, 118, 10, 55, 43, 116, 18, 28, 87].freeze
    SALT = 44499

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
