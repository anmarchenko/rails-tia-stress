# frozen_string_literal: true

module WorkloadPaths
  class Path0874
    INDEX = 874
    MODEL_OFFSETS = [165, 182, 100, 73, 29, 12, 183].freeze
    SALT = 69492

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
