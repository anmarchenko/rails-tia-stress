# frozen_string_literal: true

module WorkloadPaths
  class Path1462
    INDEX = 1462
    MODEL_OFFSETS = [61, 156, 79, 34, 49, 90, 105, 128, 162, 113, 94].freeze
    SALT = 20920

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
