# frozen_string_literal: true

module WorkloadPaths
  class Path4853
    INDEX = 4853
    MODEL_OFFSETS = [163, 52, 34, 51, 91, 144, 9].freeze
    SALT = 30868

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
