# frozen_string_literal: true

module WorkloadPaths
  class Path2593
    INDEX = 2593
    MODEL_OFFSETS = [27, 146, 14, 2, 151, 192, 93].freeze
    SALT = 65176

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
