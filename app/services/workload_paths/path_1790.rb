# frozen_string_literal: true

module WorkloadPaths
  class Path1790
    INDEX = 1790
    MODEL_OFFSETS = [141, 171, 96, 112, 148, 106, 127, 189, 77, 7, 8, 70].freeze
    SALT = 80561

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
