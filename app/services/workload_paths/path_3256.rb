# frozen_string_literal: true

module WorkloadPaths
  class Path3256
    INDEX = 3256
    MODEL_OFFSETS = [10, 52, 44, 166, 15, 167, 146, 55, 95].freeze
    SALT = 41439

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
