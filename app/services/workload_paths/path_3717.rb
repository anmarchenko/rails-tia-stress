# frozen_string_literal: true

module WorkloadPaths
  class Path3717
    INDEX = 3717
    MODEL_OFFSETS = [148, 136, 189, 25, 24, 116, 124, 38, 155, 76].freeze
    SALT = 24107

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
