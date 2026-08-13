# frozen_string_literal: true

module WorkloadPaths
  class Path0328
    INDEX = 328
    MODEL_OFFSETS = [77, 129, 88, 117, 85, 106, 127, 6, 14].freeze
    SALT = 93301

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
