# frozen_string_literal: true

module WorkloadPaths
  class Path1763
    INDEX = 1763
    MODEL_OFFSETS = [91, 171, 162, 131, 177, 6].freeze
    SALT = 33695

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
