# frozen_string_literal: true

module WorkloadPaths
  class Path1958
    INDEX = 1958
    MODEL_OFFSETS = [70, 160, 57, 163, 172, 112, 43, 147, 171, 103, 104, 157].freeze
    SALT = 85665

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
