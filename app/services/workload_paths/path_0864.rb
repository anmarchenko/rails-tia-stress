# frozen_string_literal: true

module WorkloadPaths
  class Path0864
    INDEX = 864
    MODEL_OFFSETS = [80, 157, 92, 115, 117, 79, 87, 61, 199, 63, 78, 123].freeze
    SALT = 42565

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
