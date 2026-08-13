# frozen_string_literal: true

module WorkloadPaths
  class Path2905
    INDEX = 2905
    MODEL_OFFSETS = [161, 36, 138, 104, 46, 146, 165].freeze
    SALT = 21983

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
