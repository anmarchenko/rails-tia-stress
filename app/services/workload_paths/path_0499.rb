# frozen_string_literal: true

module WorkloadPaths
  class Path0499
    INDEX = 499
    MODEL_OFFSETS = [180, 136, 94, 60, 46, 128, 153, 177, 98, 28, 6].freeze
    SALT = 16414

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
