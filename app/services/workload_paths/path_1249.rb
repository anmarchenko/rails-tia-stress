# frozen_string_literal: true

module WorkloadPaths
  class Path1249
    INDEX = 1249
    MODEL_OFFSETS = [48, 38, 8, 183, 121, 50, 146, 33, 160, 179, 52, 148].freeze
    SALT = 61849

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
