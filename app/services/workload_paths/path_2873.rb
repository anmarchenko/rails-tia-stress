# frozen_string_literal: true

module WorkloadPaths
  class Path2873
    INDEX = 2873
    MODEL_OFFSETS = [12, 21, 72, 60, 138, 98, 183, 18, 47, 130, 61, 6].freeze
    SALT = 54401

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
