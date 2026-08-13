# frozen_string_literal: true

module WorkloadPaths
  class Path1303
    INDEX = 1303
    MODEL_OFFSETS = [104, 63, 65, 102, 126, 75, 137, 58, 193, 40, 18, 48].freeze
    SALT = 98359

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
