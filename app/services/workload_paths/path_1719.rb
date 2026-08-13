# frozen_string_literal: true

module WorkloadPaths
  class Path1719
    INDEX = 1719
    MODEL_OFFSETS = [192, 118, 72, 199, 152, 99, 108, 167, 63, 136, 184, 151].freeze
    SALT = 12018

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
