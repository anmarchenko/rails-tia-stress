# frozen_string_literal: true

module WorkloadPaths
  class Path4551
    INDEX = 4551
    MODEL_OFFSETS = [105, 20, 37, 23, 98, 150, 40, 24, 28, 41].freeze
    SALT = 78026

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
