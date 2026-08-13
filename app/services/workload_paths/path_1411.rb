# frozen_string_literal: true

module WorkloadPaths
  class Path1411
    INDEX = 1411
    MODEL_OFFSETS = [84, 29, 10, 123, 36, 31, 172, 58, 167, 63].freeze
    SALT = 44605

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
