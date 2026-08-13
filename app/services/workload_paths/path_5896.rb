# frozen_string_literal: true

module WorkloadPaths
  class Path5896
    INDEX = 5896
    MODEL_OFFSETS = [105, 3, 95, 31, 75, 185, 48, 130, 89, 16].freeze
    SALT = 42665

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
