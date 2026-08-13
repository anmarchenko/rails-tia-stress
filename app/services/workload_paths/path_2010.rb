# frozen_string_literal: true

module WorkloadPaths
  class Path2010
    INDEX = 2010
    MODEL_OFFSETS = [130, 74, 84, 57, 45, 93, 1, 133, 9, 24].freeze
    SALT = 76472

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
