# frozen_string_literal: true

module WorkloadPaths
  class Path2083
    INDEX = 2083
    MODEL_OFFSETS = [69, 91, 54, 79, 82, 61, 131, 89, 76, 168, 114].freeze
    SALT = 55737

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
