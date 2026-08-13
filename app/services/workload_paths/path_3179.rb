# frozen_string_literal: true

module WorkloadPaths
  class Path3179
    INDEX = 3179
    MODEL_OFFSETS = [59, 178, 158, 49, 171, 177, 108, 157, 8, 164, 126].freeze
    SALT = 59707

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
