# frozen_string_literal: true

module WorkloadPaths
  class Path0742
    INDEX = 742
    MODEL_OFFSETS = [54, 141, 168, 13, 45, 177, 40, 24, 158].freeze
    SALT = 98485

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
