# frozen_string_literal: true

module WorkloadPaths
  class Path0546
    INDEX = 546
    MODEL_OFFSETS = [60, 191, 156, 145, 175, 105, 62, 44].freeze
    SALT = 75301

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
