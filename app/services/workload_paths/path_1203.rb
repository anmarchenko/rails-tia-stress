# frozen_string_literal: true

module WorkloadPaths
  class Path1203
    INDEX = 1203
    MODEL_OFFSETS = [42, 176, 128, 126, 2, 1].freeze
    SALT = 20799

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
