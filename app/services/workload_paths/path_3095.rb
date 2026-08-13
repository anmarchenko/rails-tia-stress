# frozen_string_literal: true

module WorkloadPaths
  class Path3095
    INDEX = 3095
    MODEL_OFFSETS = [78, 6, 181, 166, 175, 70, 77, 142, 124, 112, 171, 94].freeze
    SALT = 59350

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
