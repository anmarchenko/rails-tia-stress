# frozen_string_literal: true

module WorkloadPaths
  class Path1516
    INDEX = 1516
    MODEL_OFFSETS = [165, 103, 21, 170, 115, 116, 67, 98, 14, 77].freeze
    SALT = 39090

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
