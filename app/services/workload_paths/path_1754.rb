# frozen_string_literal: true

module WorkloadPaths
  class Path1754
    INDEX = 1754
    MODEL_OFFSETS = [121, 90, 153, 1, 118, 14, 190, 129, 140, 95, 65, 176].freeze
    SALT = 40521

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
