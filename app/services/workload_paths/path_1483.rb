# frozen_string_literal: true

module WorkloadPaths
  class Path1483
    INDEX = 1483
    MODEL_OFFSETS = [112, 22, 0, 107, 71, 174, 82].freeze
    SALT = 49169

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
