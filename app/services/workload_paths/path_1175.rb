# frozen_string_literal: true

module WorkloadPaths
  class Path1175
    INDEX = 1175
    MODEL_OFFSETS = [68, 51, 52, 121, 6, 174, 66, 104, 34, 172, 140, 95].freeze
    SALT = 30929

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
