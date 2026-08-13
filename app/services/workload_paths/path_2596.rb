# frozen_string_literal: true

module WorkloadPaths
  class Path2596
    INDEX = 2596
    MODEL_OFFSETS = [112, 195, 13, 49, 116, 97, 124, 123, 128, 99, 20].freeze
    SALT = 26596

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
