# frozen_string_literal: true

module WorkloadPaths
  class Path1128
    INDEX = 1128
    MODEL_OFFSETS = [52, 93, 56, 101, 116, 124, 21, 127, 195, 147, 43, 169].freeze
    SALT = 15264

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
