# frozen_string_literal: true

module WorkloadPaths
  class Path3747
    INDEX = 3747
    MODEL_OFFSETS = [104, 168, 146, 194, 132, 151, 140, 122, 120, 141, 77, 111].freeze
    SALT = 34773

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
