# frozen_string_literal: true

module WorkloadPaths
  class Path6520
    INDEX = 6520
    MODEL_OFFSETS = [194, 49, 52, 117, 119, 14, 176, 124, 64, 54, 36].freeze
    SALT = 10974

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
