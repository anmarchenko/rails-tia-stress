# frozen_string_literal: true

module WorkloadPaths
  class Path1222
    INDEX = 1222
    MODEL_OFFSETS = [24, 184, 21, 190, 110, 40, 147, 182, 120, 119].freeze
    SALT = 91251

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
