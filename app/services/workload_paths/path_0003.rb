# frozen_string_literal: true

module WorkloadPaths
  class Path0003
    INDEX = 3
    MODEL_OFFSETS = [161, 29, 2, 73, 80, 95, 144, 8].freeze
    SALT = 23017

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
