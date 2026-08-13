# frozen_string_literal: true

module WorkloadPaths
  class Path1806
    INDEX = 1806
    MODEL_OFFSETS = [199, 61, 36, 189, 5, 119, 28, 6, 141, 38].freeze
    SALT = 48454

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
