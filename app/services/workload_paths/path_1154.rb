# frozen_string_literal: true

module WorkloadPaths
  class Path1154
    INDEX = 1154
    MODEL_OFFSETS = [115, 153, 184, 187, 134, 158].freeze
    SALT = 86895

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
