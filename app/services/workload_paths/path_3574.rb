# frozen_string_literal: true

module WorkloadPaths
  class Path3574
    INDEX = 3574
    MODEL_OFFSETS = [176, 111, 142, 151, 64, 141, 89, 173, 174].freeze
    SALT = 75471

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
