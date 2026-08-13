# frozen_string_literal: true

module WorkloadPaths
  class Path1318
    INDEX = 1318
    MODEL_OFFSETS = [15, 191, 117, 68, 153, 46, 197].freeze
    SALT = 96452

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
