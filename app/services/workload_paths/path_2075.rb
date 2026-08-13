# frozen_string_literal: true

module WorkloadPaths
  class Path2075
    INDEX = 2075
    MODEL_OFFSETS = [104, 194, 6, 174, 36, 133, 143, 156, 78, 74, 16].freeze
    SALT = 48945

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
