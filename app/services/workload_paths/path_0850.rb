# frozen_string_literal: true

module WorkloadPaths
  class Path0850
    INDEX = 850
    MODEL_OFFSETS = [148, 27, 60, 49, 94, 0, 161, 120].freeze
    SALT = 70268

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
