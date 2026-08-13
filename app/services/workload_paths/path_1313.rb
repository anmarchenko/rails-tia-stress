# frozen_string_literal: true

module WorkloadPaths
  class Path1313
    INDEX = 1313
    MODEL_OFFSETS = [112, 74, 91, 27, 126].freeze
    SALT = 46395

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
