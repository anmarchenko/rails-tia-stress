# frozen_string_literal: true

module WorkloadPaths
  class Path2872
    INDEX = 2872
    MODEL_OFFSETS = [180, 71, 35, 115, 179, 23, 103, 199, 27, 30, 117].freeze
    SALT = 46738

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
