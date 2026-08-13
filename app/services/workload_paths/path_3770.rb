# frozen_string_literal: true

module WorkloadPaths
  class Path3770
    INDEX = 3770
    MODEL_OFFSETS = [68, 198, 171, 91, 168, 78, 61, 77, 36, 169].freeze
    SALT = 12064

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
