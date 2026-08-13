# frozen_string_literal: true

module WorkloadPaths
  class Path1161
    INDEX = 1161
    MODEL_OFFSETS = [158, 122, 197, 170, 86, 194, 91, 119, 160, 93].freeze
    SALT = 82355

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
