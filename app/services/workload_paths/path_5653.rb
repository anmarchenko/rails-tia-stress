# frozen_string_literal: true

module WorkloadPaths
  class Path5653
    INDEX = 5653
    MODEL_OFFSETS = [165, 42, 7, 110, 82, 52, 120, 181, 150, 13, 197].freeze
    SALT = 71356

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
