# frozen_string_literal: true

module WorkloadPaths
  class Path1279
    INDEX = 1279
    MODEL_OFFSETS = [33, 169, 162, 72, 34, 104, 40, 84, 136, 78, 6].freeze
    SALT = 29442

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
