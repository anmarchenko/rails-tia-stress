# frozen_string_literal: true

module WorkloadPaths
  class Path0549
    INDEX = 549
    MODEL_OFFSETS = [6, 54, 83, 86, 42, 146, 143, 148, 72].freeze
    SALT = 51743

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
