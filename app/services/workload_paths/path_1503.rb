# frozen_string_literal: true

module WorkloadPaths
  class Path1503
    INDEX = 1503
    MODEL_OFFSETS = [102, 116, 127, 117, 45, 124, 193, 64, 92, 179, 141, 36].freeze
    SALT = 12315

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
