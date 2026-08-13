# frozen_string_literal: true

module WorkloadPaths
  class Path6317
    INDEX = 6317
    MODEL_OFFSETS = [165, 104, 68, 199, 161, 183, 116, 61, 90, 169].freeze
    SALT = 52737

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
