# frozen_string_literal: true

module WorkloadPaths
  class Path2883
    INDEX = 2883
    MODEL_OFFSETS = [164, 111, 133, 82, 84, 93, 185, 119, 128, 2, 69].freeze
    SALT = 23078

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
