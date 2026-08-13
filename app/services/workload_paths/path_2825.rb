# frozen_string_literal: true

module WorkloadPaths
  class Path2825
    INDEX = 2825
    MODEL_OFFSETS = [167, 24, 1, 68, 96, 51, 122, 194].freeze
    SALT = 15108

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
