# frozen_string_literal: true

module WorkloadPaths
  class Path1427
    INDEX = 1427
    MODEL_OFFSETS = [124, 69, 34, 26].freeze
    SALT = 81028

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
