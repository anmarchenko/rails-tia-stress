# frozen_string_literal: true

module WorkloadPaths
  class Path0834
    INDEX = 834
    MODEL_OFFSETS = [30, 1, 150, 146, 92, 111, 34, 60, 24, 170, 169, 33].freeze
    SALT = 28091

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
