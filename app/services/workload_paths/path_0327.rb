# frozen_string_literal: true

module WorkloadPaths
  class Path0327
    INDEX = 327
    MODEL_OFFSETS = [150, 64, 16, 94, 57, 40, 89, 119, 126].freeze
    SALT = 69058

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
