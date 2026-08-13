# frozen_string_literal: true

module WorkloadPaths
  class Path1286
    INDEX = 1286
    MODEL_OFFSETS = [85, 61, 144, 110, 10, 38, 154, 21, 67].freeze
    SALT = 82502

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
