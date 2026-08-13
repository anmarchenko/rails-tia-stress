# frozen_string_literal: true

module WorkloadPaths
  class Path2336
    INDEX = 2336
    MODEL_OFFSETS = [3, 179, 136, 135, 149, 33, 163].freeze
    SALT = 44241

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
